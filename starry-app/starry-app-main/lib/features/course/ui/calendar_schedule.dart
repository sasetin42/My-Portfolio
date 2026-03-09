import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CourseSchedule {
  final DateTime date;
  final String title;
  final String time;
  final String description;

  CourseSchedule({
    required this.date,
    required this.title,
    required this.time,
    required this.description,
  });
}

final List<CourseSchedule> sampleCourseSchedules = [
  CourseSchedule(
    date: DateTime(2026, 1, 23),
    title: "English Grammar",
    time: "10:00 AM - 11:30 AM",
    description: "Learn grammar rules and improve your English skills.",
  ),
  CourseSchedule(
    date: DateTime(2026, 1, 28),
    title: "English Grammar",
    time: "10:00 AM - 11:30 AM",
    description: "Learn grammar rules and improve your English skills.",
  ),
  CourseSchedule(
    date: DateTime(2026, 1, 29),
    title: "Math Fundamentals",
    time: "1:00 PM - 2:30 PM",
    description: "Focus on algebra and geometry basics.",
  ),
  CourseSchedule(
    date: DateTime(2026, 1, 18),
    title: "History: Ancient Civilizations",
    time: "9:00 AM - 10:30 AM",
    description:
        "Explore ancient civilizations and their impact on modern society.",
  ),
  // multiple courses on the same day
  CourseSchedule(
    date: DateTime(2026, 2, 1),
    title: "Physics Introduction",
    time: "11:00 AM - 12:30 PM",
    description: "Basic principles of physics with interactive examples.",
  ),
];

class CalendarSchedule extends StatefulWidget {
  const CalendarSchedule({super.key, required this.courses});

  final List<CourseSchedule> courses;

  @override
  State<CalendarSchedule> createState() => _CalendarScheduleState();
}

class _CalendarScheduleState extends State<CalendarSchedule> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  bool isSameDayOnly(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  List<CourseSchedule> _getCoursesForDay(DateTime day) {
    return widget.courses
        .where((course) => isSameDayOnly(course.date, day))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: TableCalendar(
            firstDay: DateTime.now(),
            lastDay: DateTime(2026, 12, 31),
            focusedDay: _focusedDay,

            headerStyle: HeaderStyle(
              formatButtonVisible:
                  false, // hide the 2-weeks/month toggle button
              titleCentered: true,
              titleTextStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              leftChevronIcon: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Padding(
                  padding: EdgeInsets.only(
                    left: 12.0,
                    top: 8,
                    bottom: 8,
                    right: 8,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 16,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              rightChevronIcon: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Padding(
                  padding: EdgeInsets.only(
                    left: 12.0,
                    top: 8,
                    bottom: 8,
                    right: 8,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              headerPadding: const EdgeInsets.symmetric(vertical: 8),
            ),
            daysOfWeekStyle: const DaysOfWeekStyle(
              weekdayStyle: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              weekendStyle: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),

            selectedDayPredicate: (day) =>
                isSameDayOnly(day, _selectedDay ?? DateTime(0)),
            onDaySelected: (selectedDay, focusedDay) {
              final coursesForDay = _getCoursesForDay(selectedDay);
              if (coursesForDay.isNotEmpty) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              }
            },

            calendarBuilders: CalendarBuilders(
              todayBuilder: (context, day, focusedDay) {
                final coursesForDay = _getCoursesForDay(day);
                final isPast = day.isBefore(DateTime.now());
                if (coursesForDay.isNotEmpty)
                 { return _buildCourseDay(day, isPast: isPast);}
                // today with no course
                return Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.orangeAccent.withAlpha(60),
                  ),
                  child: Text(
                    '${day.day}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
              defaultBuilder: (context, day, focusedDay) {
                final coursesForDay = _getCoursesForDay(day);
                if (coursesForDay.isNotEmpty) {
                  final isPast = day.isBefore(DateTime.now());
                  return _buildCourseDay(day, isPast: isPast);
                }
                return null;
              },
              selectedBuilder: (context, day, focusedDay) {
                final coursesForDay = _getCoursesForDay(day);
                if (coursesForDay.isEmpty) return null;

                final isPast = day.isBefore(DateTime.now());
                return _buildCourseDay(
                  day,
                  isSelected: !isPast,
                  isPast: isPast,
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Show course details if a day is selected
        if (_selectedDay != null && _getCoursesForDay(_selectedDay!).isNotEmpty)
          ..._getCoursesForDay(_selectedDay!).map(
            (course) => Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(course.title),
                subtitle: Text('${course.time}\n${course.description}'),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCourseDay(
    DateTime day, {
    bool isSelected = false,
    bool isPast = false,
  }) {
    Color bgColor;

    if (isSelected) {
      bgColor = Colors.blue.withAlpha(140); // selected course
    } else {
      bgColor = Colors.blue.withAlpha(30); // future course
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(
            '${day.day}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        const Positioned(
          bottom: 6,
          child: CircleAvatar(radius: 2, backgroundColor: Colors.blue),
        ),
      ],
    );
  }
}
