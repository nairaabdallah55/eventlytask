import 'package:flutter/material.dart';

class EditEventDateTimeSection extends StatelessWidget {
  final String selectedDate;
  final String selectedTime;
  final Function(String) onDateChanged;
  final Function(String) onTimeChanged;

  const EditEventDateTimeSection({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.onDateChanged,
    required this.onTimeChanged,
  });

  Future<void> _pickDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      onDateChanged("${picked.day}-${picked.month}-${picked.year}");
    }
  }

  Future<void> _pickTime(BuildContext context) async {
    TimeOfDay? picked =
    await showTimePicker(context: context, initialTime: TimeOfDay.now());

    if (picked != null) {
      onTimeChanged(picked.format(context));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [

          Row(
            children: [
              Image.asset(
                'assets/images/frame.png',
                width: 40,
              ),
              const SizedBox(width: 8),
              const Text(
                'Event Date',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => _pickDate(context),
                child: Text(
                  selectedDate,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Image.asset(
                'assets/images/clock.png',
                width: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                'Event Time',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => _pickTime(context),
                child: Text(
                  selectedTime,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}