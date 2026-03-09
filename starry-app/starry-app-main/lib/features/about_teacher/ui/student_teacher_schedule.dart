import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class StudentTeacherSchedule extends StatefulWidget {
  const StudentTeacherSchedule({super.key});

  @override
  State<StudentTeacherSchedule> createState() => _StudentTeacherScheduleState();
}

class _StudentTeacherScheduleState extends State<StudentTeacherSchedule> {
  late DateTime _focusedDay;
  DateTime? _selectedDay;

  final Map<String, List<String>> teacherSchedules = {
    '2025-11-06': ['Reservation available (Expired)'],
    '2025-11-07': ['Morning slot open (Expired)'],
    '2025-11-08': ['Reservation available', 'Morning slot open'],
    '2025-11-10': ['Available: 1PM - 3PM'],
    '2025-11-12': ['Fully booked'],
  };

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
  }

  List<String> _getEventsForDay(DateTime day) {
    final key = DateFormat('yyyy-MM-dd').format(day);
    return teacherSchedules[key] ?? [];
  }

  bool _isExpired(DateTime date) {
    final now = DateTime.now();
    return date.isBefore(DateTime(now.year, now.month, now.day));
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    final events = _getEventsForDay(selectedDay);

    // Only continue if the day has schedule (future or expired)
    if (events.isEmpty) return;

    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });

    // Show modal bottom sheet always
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final isPast = _isExpired(selectedDay);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${isPast ? "Expired Schedules" : "Schedules"} for ${DateFormat.yMMMd().format(selectedDay)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(),
              ...events.map(
                (e) => ListTile(
                  leading: Icon(
                    Icons.event_note,
                    color: isPast ? Colors.grey : Colors.blueAccent,
                  ),
                  title: Text(
                    e,
                    style: TextStyle(
                      color: isPast ? Colors.grey.shade600 : Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TableCalendar<String>(
        firstDay: DateTime.utc(2025, 1, 1),
        lastDay: DateTime.utc(2025, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) =>
            _selectedDay != null && isSameDay(_selectedDay, day),
        onDaySelected: _onDaySelected,
        eventLoader: _getEventsForDay,
        calendarFormat: CalendarFormat.month,

        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, date, _) {
            final events = _getEventsForDay(date);
            final isSelected =
                _selectedDay != null && isSameDay(_selectedDay, date);
            // final isToday = isSameDay(DateTime.now(), date);
            final now = DateTime.now();
            final isPast = date.isBefore(
              DateTime(now.year, now.month, now.day),
            );

            // Default fill color
            Color fillColor = Colors.grey.shade200;

            // Highlight days with events
            if (events.isNotEmpty) fillColor = Colors.blue.shade300;

            // Highlight today
            // if (isToday) fillColor = Colors.orangeAccent.shade100;

            // Highlight selected
            if (isSelected) fillColor = Colors.blue.shade400;

            // Highlight expired schedule
            if (events.isNotEmpty && isPast) {
              fillColor = Colors.grey.shade400; // expired schedule color
            }

            return Container(
              margin: const EdgeInsets.all(6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: fillColor,
              ),
              child: Text(
                '${date.day}',
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            );
          },
        ),

        calendarStyle: CalendarStyle(
          isTodayHighlighted: false,
          outsideDaysVisible: true,
          weekendDecoration: BoxDecoration(
            color: Colors.grey.shade200,
            shape: BoxShape.circle,
          ),

          weekendTextStyle: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
          defaultTextStyle: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
          defaultDecoration: BoxDecoration(
            color: Colors.grey.shade200,
            shape: BoxShape.circle,
          ),
          todayDecoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.transparent,
          ),
          markerDecoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.transparent,
          ),
          selectedTextStyle: TextStyle(
            color: Colors.blue.shade800,
            fontWeight: FontWeight.bold,
          ),
          selectedDecoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.blue.shade800, width: 3),
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
