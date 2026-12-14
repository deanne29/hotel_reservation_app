
import 'package:flutter/material.dart';
import 'package:hotel_reservation_app/room_type.dart';
import 'package:hotel_reservation_app/validators.dart';
import 'package:hotel_reservation_app/room_list_page.dart';
import 'gemini_page.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _phoneController =
      TextEditingController();

  DateTime? _checkInDate;
  String? _dateError;
  int _guestCount = 1;
  RoomType _roomType = RoomType.single;
  bool _breakfast = false;
  bool _policyAccepted = false;
  String? _policyError;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final today = DateTime.now();

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _checkInDate ?? today,
      firstDate: today,
      lastDate: DateTime(today.year + 1, today.month, today.day),
    );

    if (selectedDate != null) {
      setState(() {
        _checkInDate = selectedDate;
        _dateError = null;
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  void _submit() {
    final isFormValid = _formKey.currentState!.validate();

    setState(() {
      _dateError = _checkInDate == null
          ? 'Please select a check-in date'
          : null;

      _policyError = _policyAccepted
          ? null
          : 'Please accept the booking policy';
    });

    if (!isFormValid ||
        _checkInDate == null ||
        !_policyAccepted) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RoomListPage(
          preferredRoom: _roomType,
          guestCount: _guestCount,
          checkIn: _formatDate(_checkInDate!),
          guestName: _nameController.text.trim(),
          phoneNumber: _phoneController.text.trim(),
          breakfast: _breakfast,
        ),
      ),
    );
  }

  void _openGemini() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const GeminiPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel Reservation'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Book Your Stay',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              const Text('Guest Name'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                autovalidateMode:
                    AutovalidateMode.onUserInteraction,
                decoration: const InputDecoration(
                  hintText: 'Enter your full name',
                  border: OutlineInputBorder(),
                ),
                validator: Validators.validateName,
              ),

              const SizedBox(height: 20),

              const Text('Phone Number'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                autovalidateMode:
                    AutovalidateMode.onUserInteraction,
                decoration: const InputDecoration(
                  hintText: 'Enter your phone number',
                  border: OutlineInputBorder(),
                ),
                validator: Validators.validatePhone,
              ),

              const SizedBox(height: 20),

              const Text('Check-in Date'),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _selectDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  _checkInDate == null
                      ? 'Select Check-in Date'
                      : _formatDate(_checkInDate!),
                ),
              ),

              if (_dateError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    _dateError!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              Text('Number of Guests: $_guestCount'),
              Slider(
                value: _guestCount.toDouble(),
                min: 1,
                max: 6,
                divisions: 5,
                label: '$_guestCount',
                onChanged: (value) {
                  setState(() {
                    _guestCount = value.toInt();
                  });
                },
              ),

              const SizedBox(height: 12),

              const Text('Room Type'),
              const SizedBox(height: 8),
              SegmentedButton<RoomType>(
                segments: const [
                  ButtonSegment(
                    value: RoomType.single,
                    label: Text('Single'),
                  ),
                  ButtonSegment(
                    value: RoomType.double,
                    label: Text('Double'),
                  ),
                  ButtonSegment(
                    value: RoomType.family,
                    label: Text('Family'),
                  ),
                ],
                selected: {_roomType},
                onSelectionChanged: (selection) {
                  setState(() {
                    _roomType = selection.first;
                  });
                },
              ),

              const SizedBox(height: 16),

              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Include Breakfast'),
                value: _breakfast,
                onChanged: (value) {
                  setState(() {
                    _breakfast = value;
                  });
                },
              ),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'I agree to the booking policy',
                ),
                value: _policyAccepted,
                onChanged: (value) {
                  setState(() {
                    _policyAccepted = value ?? false;
                    _policyError = _policyAccepted
                        ? null
                        : 'Please accept the booking policy';
                  });
                },
              ),

              if (_policyError != null)
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text(
                    _policyError!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Text('Reserve'),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _openGemini,
                  icon: const Icon(Icons.smart_toy),
                  label: const Text('Gemini Assistant'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.teal,
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
