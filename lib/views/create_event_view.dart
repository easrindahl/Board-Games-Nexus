import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:team4_group_project/models/event_handler.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_typeahead/flutter_typeahead.dart';


Future<List<String>> _fetchAddressSuggestions(String input) async {
  if (input.isEmpty) return [];

  // Build the Nominatim URL
  final url = Uri.parse(
    "https://nominatim.openstreetmap.org/search?q=$input&format=json&addressdetails=1&limit=5"
  );

  final response = await http.get(url, headers: {
    "User-Agent": "Team4GroupProjectApp" // Nominatim requires a User-Agent
  });

  if (response.statusCode != 200) return [];

  final data = jsonDecode(response.body) as List;

  // Extract display_name from each result
  return data.map<String>((item) => item['display_name'] as String).toList();
}


class CreateEventView extends StatefulWidget {
  final String title;
  const CreateEventView({super.key, required this.title});

  @override
  State<CreateEventView> createState() => _CreateEventViewState();
}

class _CreateEventViewState extends State<CreateEventView> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _date = ''; // simple date string for now
  TimeOfDay? _time;
  String _location = '';
  String _description = '';
  bool _loading = false;
  List<String> _attendees = [];
  DateTime? _selectedDate;

Future<void> _pickDate() async {
  final result = await showDatePicker(
    context: context,
    initialDate: _selectedDate ?? DateTime.now(),
    firstDate: DateTime(2020),
    lastDate: DateTime(2100),
  );

  if (result != null) {
    setState(() {
      _selectedDate = result;
      _date = "${result.year}-${result.month.toString().padLeft(2, '0')}-${result.day.toString().padLeft(2, '0')}";
    });
  }
}

  Future<void> _pickTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (result != null) setState(() => _time = result);
  }

  Future<void> _createEvent() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() => _loading = true);
    try {
      Timestamp timestamp;
      if (_time != null) {
        // Parse the date string (expected YYYY-MM-DD). If parsing fails,
        // fall back to today.
        DateTime parsedDate;
        try {
          parsedDate = DateTime.parse(_date);
        } catch (_) {
          parsedDate = DateTime.now();
        }
        final combined = DateTime(
          parsedDate.year,
          parsedDate.month,
          parsedDate.day,
          _time!.hour,
          _time!.minute,
        );
        timestamp = Timestamp.fromDate(combined.toUtc());
      } else {
        timestamp = Timestamp.now();
      }

      await EventModel.CreateEvent(
        _title,
        _date,
        _description,
        timestamp,
        _location,
        _attendees,
        [],
      );
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Event created')));
        Navigator.of(context).pop();
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error creating event: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Event')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
                onSaved: (v) => _title = v!.trim(),
              ),
              const SizedBox(height: 8),
              GestureDetector(
  onTap: _pickDate,
  child: AbsorbPointer(
    child: TextFormField(
      decoration: const InputDecoration(
        labelText: 'Date',
        suffixIcon: Icon(Icons.calendar_month),
      ),
      controller: TextEditingController(
        text: _selectedDate == null
            ? ''
            : "${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}",
      ),
      validator: (v) =>
          (v == null || v.trim().isEmpty) ? 'Pick a date' : null,
    ),
  ),
),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _time != null
                          ? 'Time: ${_time!.format(context)}'
                          : 'No time selected',
                    ),
                  ),
                  TextButton(
                    onPressed: _pickTime,
                    child: const Text('Pick Time'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TypeAheadFormField<String>(
               textFieldConfiguration: TextFieldConfiguration(
                decoration: const InputDecoration(labelText: 'Location'),
      controller: TextEditingController(text: _location),
    onChanged: (value) => _location = value,
  ),
  suggestionsCallback: (pattern) async {
    return await _fetchAddressSuggestions(pattern);
  },
  itemBuilder: (context, suggestion) {
    return ListTile(title: Text(suggestion));
  },
  onSuggestionSelected: (suggestion) {
    setState(() {
      _location = suggestion;
    });
  },
  validator: (v) =>
      (v == null || v.trim().isEmpty) ? 'Enter a location' : null,
  onSaved: (v) => _location = v!.trim(),
),


              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 4,
                onSaved: (v) => _description = v?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loading ? null : _createEvent,
                child: _loading
                    ? const CircularProgressIndicator()
                    : const Text('Create Event'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
