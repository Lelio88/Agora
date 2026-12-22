/**
 * Le widget d'écran d'accueil : un seul, redimensionnable. Petit, il montre
 * le jour ; large, les sept prochains jours ; grand, le mois.
 *
 * Il dessine la copie qu'écrit l'app (`widget_snapshot.dart`, qui fait foi
 * pour les noms de champs) : aucun accès au serveur, aucun calcul de date
 * au-delà du choix du jour courant. Redessiné à chaque écriture de la copie,
 * à chaque changement de taille et toutes les 30 min (le jour passe et les
 * rdv finis s'effacent sans que l'app s'ouvre).
 */
package app.agora.widget

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.os.Bundle
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.ForegroundColorSpan
import android.widget.RemoteViews
import app.agora.MainActivity
import app.agora.R
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import es.antonborri.home_widget.HomeWidgetProvider
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

private const val SNAPSHOT_KEY = "agora_snapshot"

// Seuils et hauteurs en dp, accordés aux mises en page.
private const val WIDE = 250
private const val WEEK_HEIGHT = 150
private const val MONTH_HEIGHT = 300
private const val HEADER_HEIGHT = 44
private const val ROW_HEIGHT = 21
private const val NARROW_ROW_HEIGHT = 34

// Sous ce nombre de lignes, la semaine montre deux rdv par jour au plus.
private const val ROOMY_ROWS = 10

class AgoraWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        for (id in appWidgetIds) draw(context, appWidgetManager, id, widgetData)
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle,
    ) {
        draw(context, appWidgetManager, appWidgetId, HomeWidgetPlugin.getData(context))
    }

    private fun draw(
        context: Context,
        manager: AppWidgetManager,
        id: Int,
        data: SharedPreferences,
    ) {
        // En portrait : la largeur minimale et la hauteur maximale.
        val options = manager.getAppWidgetOptions(id)
        val width = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH)
        val height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT)

        val views = RemoteViews(context.packageName, R.layout.widget_agora)
        views.removeAllViews(R.id.widget_content)
        views.setOnClickPendingIntent(
            R.id.widget_root,
            HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
        )
        try {
            fill(context, views, data.getString(SNAPSHOT_KEY, null), width, height)
        } catch (_: JSONException) {
            // Copie illisible (autre version de l'app) : la prochaine la remplace.
            message(context, views, context.getString(R.string.widget_no_data))
        }
        manager.updateAppWidget(id, views)
    }

    private fun fill(
        context: Context,
        views: RemoteViews,
        raw: String?,
        width: Int,
        height: Int,
    ) {
        if (raw == null) {
            message(context, views, context.getString(R.string.widget_no_data))
            return
        }
        val snapshot = JSONObject(raw)
        val days = snapshot.getJSONObject("days")
        val today = Calendar.getInstance()
        val day = days.optJSONObject(key(today))
        if (day == null) {
            message(context, views, snapshot.getString("stale"))
            return
        }
        val rows = ((height - HEADER_HEIGHT) / ROW_HEIGHT).coerceAtLeast(1)
        when {
            width >= WIDE && height >= MONTH_HEIGHT -> month(context, views, snapshot, today)
            width >= WIDE && height >= WEEK_HEIGHT -> week(context, views, days, today, rows)
            width >= WIDE -> day(context, views, snapshot, day, rows, R.layout.widget_event)
            else -> {
                // Étroit : l'heure passe au-dessus du titre.
                val tall = ((height - HEADER_HEIGHT) / NARROW_ROW_HEIGHT).coerceAtLeast(1)
                day(context, views, snapshot, day, tall, R.layout.widget_event_narrow)
            }
        }
    }

    private fun message(context: Context, views: RemoteViews, text: String) {
        views.setTextViewText(R.id.widget_title, context.getString(R.string.app_name_widget))
        views.addView(R.id.widget_content, note(context, text))
    }

    private fun day(
        context: Context,
        views: RemoteViews,
        snapshot: JSONObject,
        day: JSONObject,
        rows: Int,
        layout: Int,
    ) {
        views.setTextViewText(R.id.widget_title, day.getString("label"))
        var events = day.getJSONArray("events").objects()
        if (events.isEmpty()) {
            views.addView(R.id.widget_content, note(context, snapshot.getString("empty")))
            return
        }
        if (events.size > rows) events = upcomingFirst(events)
        val shown = if (events.size > rows) (rows - 1).coerceAtLeast(1) else events.size
        for (event in events.take(shown)) {
            views.addView(R.id.widget_content, row(context, event, layout))
        }
        if (events.size > shown) {
            views.addView(R.id.widget_content, note(context, "+${events.size - shown}"))
        }
    }

    private fun week(
        context: Context,
        views: RemoteViews,
        days: JSONObject,
        today: Calendar,
        rows: Int,
    ) {
        views.setTextViewText(R.id.widget_title, days.getJSONObject(key(today)).getString("month"))
        var left = rows
        val date = today.clone() as Calendar
        for (offset in 0 until 7) {
            val day = days.optJSONObject(key(date)) ?: break
            date.add(Calendar.DAY_OF_MONTH, 1)
            var events = day.getJSONArray("events").objects()
            // Aujourd'hui toujours ; ensuite les seuls jours où il se passe
            // quelque chose, et jamais un titre de jour sans rdv dessous.
            if (offset > 0 && events.isEmpty()) continue
            if (left < if (events.isEmpty()) 1 else 2) break
            val title = RemoteViews(context.packageName, R.layout.widget_day_title)
            // Un jour chargé ne doit pas chasser le reste de la semaine.
            val room = minOf(left - 1, if (rows < ROOMY_ROWS) 2 else 4)
            if (events.size > room) events = upcomingFirst(events)
            val hidden = events.size - minOf(events.size, room)
            val label = day.getString("label")
            title.setTextViewText(
                R.id.widget_day_title,
                if (hidden > 0) "$label · +$hidden" else label,
            )
            views.addView(R.id.widget_content, title)
            left--
            for (event in events.take(room)) {
                views.addView(R.id.widget_content, row(context, event, R.layout.widget_event))
                left--
            }
        }
    }

    private fun month(
        context: Context,
        views: RemoteViews,
        snapshot: JSONObject,
        today: Calendar,
    ) {
        val days = snapshot.getJSONObject("days")
        views.setTextViewText(R.id.widget_title, days.getJSONObject(key(today)).getString("month"))

        val weekdays = snapshot.getJSONArray("weekdays")
        val header = RemoteViews(context.packageName, R.layout.widget_weekdays)
        for (i in 0 until weekdays.length()) {
            val cell = RemoteViews(context.packageName, R.layout.widget_weekday_cell)
            cell.setTextViewText(R.id.widget_weekday, weekdays.getString(i))
            header.addView(R.id.widget_weekdays, cell)
        }
        views.addView(R.id.widget_content, header)

        // Le lundi qui précède (ou est) le 1er du mois.
        val date = today.clone() as Calendar
        date.set(Calendar.DAY_OF_MONTH, 1)
        date.add(Calendar.DAY_OF_MONTH, -((date.get(Calendar.DAY_OF_WEEK) + 5) % 7))
        val month = today.get(Calendar.MONTH)
        for (week in 0 until 6) {
            // La sixième semaine seulement si le mois y déborde.
            if (week > 3 && date.get(Calendar.MONTH) != month) break
            val line = RemoteViews(context.packageName, R.layout.widget_week)
            repeat(7) {
                line.addView(R.id.widget_week, cell(context, days, date, today))
                date.add(Calendar.DAY_OF_MONTH, 1)
            }
            views.addView(R.id.widget_content, line)
        }
    }

    /** Le numéro du jour et jusqu'à trois points de couleur. */
    private fun cell(
        context: Context,
        days: JSONObject,
        date: Calendar,
        today: Calendar,
    ): RemoteViews {
        val isToday = key(date) == key(today)
        val layout = if (isToday) R.layout.widget_cell_today else R.layout.widget_cell
        val cell = RemoteViews(context.packageName, layout)
        cell.setTextViewText(R.id.widget_cell_number, date.get(Calendar.DAY_OF_MONTH).toString())
        val events = days.optJSONObject(key(date))?.getJSONArray("events")?.objects().orEmpty()
        val dots = SpannableStringBuilder()
        for (event in events.take(3)) {
            val start = dots.length
            dots.append("•")
            dots.setSpan(
                ForegroundColorSpan(color(event)),
                start,
                dots.length,
                Spanned.SPAN_EXCLUSIVE_EXCLUSIVE,
            )
        }
        cell.setTextViewText(R.id.widget_cell_dots, dots)
        if (date.get(Calendar.MONTH) != today.get(Calendar.MONTH)) {
            cell.setFloat(R.id.widget_cell, "setAlpha", 0.35f)
        }
        return cell
    }

    /** Faute de place, les rdv finis cèdent les premiers. */
    private fun upcomingFirst(events: List<JSONObject>): List<JSONObject> {
        val now = System.currentTimeMillis()
        return events.filter { it.getLong("end") > now }.ifEmpty { events }
    }

    private fun row(context: Context, event: JSONObject, layout: Int): RemoteViews {
        val row = RemoteViews(context.packageName, layout)
        row.setTextColor(R.id.widget_event_dot, color(event))
        row.setTextViewText(R.id.widget_event_time, event.getString("time"))
        row.setTextViewText(R.id.widget_event_title, event.getString("title"))
        val over = event.getLong("end") <= System.currentTimeMillis()
        // Fini, ou rdv de groupe refusé : encore là, mais en retrait.
        val faded = over || event.getBoolean("declined")
        row.setFloat(R.id.widget_event, "setAlpha", if (faded) 0.45f else 1f)
        return row
    }

    private fun note(context: Context, text: String): RemoteViews {
        val note = RemoteViews(context.packageName, R.layout.widget_note)
        note.setTextViewText(R.id.widget_note, text)
        return note
    }

    private fun color(event: JSONObject): Int =
        try {
            Color.parseColor(event.getString("color"))
        } catch (_: IllegalArgumentException) {
            Color.GRAY
        }

    private fun key(date: Calendar): String =
        SimpleDateFormat("yyyy-MM-dd", Locale.US).format(date.time)

    private fun JSONArray.objects(): List<JSONObject> = List(length()) { getJSONObject(it) }
}
