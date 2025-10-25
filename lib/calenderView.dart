import 'package:flutter/material.dart';
import 'package:team4_group_project/main.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

//As a player, I want to be able to view a calendar that can display
//events near me so I can choose if I want to attend them.

class CalendarView extends StatefulWidget{ // inherits from StatefulWidge
    const CalendarView({super.key});

@override
  // make the CalendarView (the widge) 
 //to use _CalenderViewState (the State object hold data that can change the view)
  State<CalendarView> createState() => _CalendarViewState(); // make calenderViewState private
}

  class _CalendarViewState extends State<CalendarView> { // inherits from CalenderView, from the state container CalenderView
    DateTime today = DateTime.now();
   

    
    void _onDaySelected(DateTime day, DateTime focusedDay){
        setState(() {
        today = day;
        });
    }

    @override
    Widget build(BuildContext context){
        return Scaffold(
        appBar: AppBar(title: Text("Events Calendar")),
        body: content()
    );
  }

  Widget content() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Text("Seleted Day " + today.toString().split(" ")[0]),
          Container(
              child: TableCalendar(
                  locale: ('en_US'),
                  headerStyle: HeaderStyle(formatButtonVisible: false, titleCentered: true),
                  availableGestures: AvailableGestures.all,
                  selectedDayPredicate:(day)=>isSameDay(day, today),
               focusedDay: today,
               firstDay: DateTime.utc(2015, 10, 22), 
               lastDay: DateTime.utc(2030, 10, 22),
               onDaySelected: _onDaySelected,
               ),
          ),
          const SizedBox(height: 30),
          // placeholder for events descriptions
        ],
      ),
    );
  }

  

  }
