import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:location/location.dart';

/// CalendarView allows players to view a calendar with events fetched from Firestore.
/// When a user selects a day, it shows all events happening on that date.
class CalendarView extends StatefulWidget {
  final String title;
  const CalendarView({super.key, required this.title});


  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  DateTime today = DateTime.now();
  DateTime focusedDay = DateTime.now();

  List<Map<String, dynamic>> eventsForSelectedDay = [];

  bool isLoadingEvents = false;

  @override
  void initState() {
    super.initState();
    loadEventsForDay(today);
  }

  void _onDaySelected(DateTime selectedDay, DateTime newFocusedDay) {
    setState(() {
      today = selectedDay;
      focusedDay = newFocusedDay;
    });
    loadEventsForDay(selectedDay);
  }

  Future<void> loadEventsForDay(DateTime day) async {
    setState(() {
      isLoadingEvents = true;
      eventsForSelectedDay = []; // clear previous data
    });

    try {
      final String dateString = day.toIso8601String().split('T')[0];

      final QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('Events')
          .where('EventDate', isEqualTo: dateString)
          .get();

      final List<Map<String, dynamic>> loaded = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['__docID'] = doc.id; // keep doc ID if needed later
        return data;
      }).toList();

      setState(() {
        eventsForSelectedDay = loaded;
      });
    } catch (e) {
      debugPrint('Error loading events: $e');
      setState(() {
        eventsForSelectedDay = [];
      });
    } finally {
      setState(() {
        isLoadingEvents = false;
      });
    }
  }

  // convert a DateTime into a readable 12-hour time
  String formatTime12Hour(DateTime dt) {
    final int hour = dt.hour;
    final int minute = dt.minute;
    final String minuteStr = minute.toString().padLeft(2, '0');
    final bool isPm = hour >= 12;
    final int hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final String ampm = isPm ? 'PM' : 'AM';
    return '$hour12:$minuteStr $ampm';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Events Calendar")),
      body: content(),
    );
  }

  Widget content() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Text(
            "Selected Day: ${today.toString().split(' ')[0]}",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          TableCalendar(
            locale: 'en_US',
            headerStyle: const HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
            ),
            availableGestures: AvailableGestures.all,
            selectedDayPredicate: (day) => isSameDay(day, today),
            focusedDay: focusedDay,
            firstDay: DateTime.utc(2015, 10, 22),
            lastDay: DateTime.utc(2030, 10, 22),
            onDaySelected: _onDaySelected,
          ),

          const SizedBox(height: 30),
          if (isLoadingEvents)
            const CircularProgressIndicator()
          else if (eventsForSelectedDay.isEmpty)
            const Text("No events for this day.")
          else
            Expanded(
              child: ListView.builder(
                itemCount: eventsForSelectedDay.length,
                itemBuilder: (context, index) {
                  final event = eventsForSelectedDay[index];
                  final eventTime = event['EventTime'];
                  String timeStr = '';
                  if (eventTime is Timestamp) {
                    final dateTime = eventTime.toDate();
                    timeStr = formatTime12Hour(dateTime);
                  }

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 3,
                    child: ListTile(
                      title: Text(event['Title'] ?? 'Untitled Event'),
                      subtitle: Text(
                        '${event['Description'] ?? ''}\n'
                        '${event['EventLocation'] ?? ''}\n'
                        '$timeStr',
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
