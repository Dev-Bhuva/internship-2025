import 'package:flutter/material.dart';
import '../models/movie.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, required this.movie});

  final Movie movie;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int _numTickets = 1;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  String? _validateDate(DateTime? value) {
    if (value == null) return 'Select a date';
    return null;
  }

  String? _validateTime(TimeOfDay? value) {
    if (value == null) return 'Select a show time';
    return null;
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      showDialog<void>(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: const Text('Booking Confirmed'),
          content: Text('You booked $_numTickets ticket(s) for \"${widget.movie.title}\" on '
              '${_selectedDate?.toLocal().toString().split(' ').first} at '
              '${_selectedTime?.format(context)}.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.popUntil(context, ModalRoute.withName('/home'));
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay initial = _selectedTime ?? const TimeOfDay(hour: 18, minute: 0);
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initial,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book: ${widget.movie.title}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Text('Tickets:'),
                  const SizedBox(width: 12),
                  DropdownButton<int>(
                    value: _numTickets,
                    items: List<DropdownMenuItem<int>>.generate(
                      10,
                      (int i) => DropdownMenuItem<int>(value: i + 1, child: Text('${i + 1}')),
                    ),
                    onChanged: (int? v) => setState(() => _numTickets = v ?? 1),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'Date',
                  border: OutlineInputBorder(),
                ),
                controller: TextEditingController(
                  text: _selectedDate == null ? '' : _selectedDate!.toLocal().toString().split(' ').first,
                ),
                onTap: _pickDate,
                validator: (_) => _validateDate(_selectedDate),
              ),
              const SizedBox(height: 16),
              TextFormField(
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'Show time',
                  border: OutlineInputBorder(),
                ),
                controller: TextEditingController(
                  text: _selectedTime == null ? '' : _selectedTime!.format(context),
                ),
                onTap: _pickTime,
                validator: (_) => _validateTime(_selectedTime),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Confirm Booking'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


