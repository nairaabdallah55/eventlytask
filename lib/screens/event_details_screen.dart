import 'package:flutter/material.dart';
import 'package:eventlytask/widgets/event_app_bar.dart';
import 'package:eventlytask/widgets/event_image_card.dart';
import 'package:eventlytask/widgets/event_date_time.dart';
import 'package:eventlytask/widgets/event_description_section.dart';
import 'event_edit_screen.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  String? imagePath;
  String title = "We're going to play football";
  String description =
      'Lorem ipsum dolor sit amet consectetur.Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. laculis eget quis utamet. Sit ac malesuada nisi quis feugiat.';
  String date = "21 January";
  String time = "12:12 PM";

  void updateEvent(Map<String, dynamic> result) {
    setState(() {
      if (result['image'] != null) imagePath = result['image'];
      if (result['title'] != null) title = result['title'];
      if (result['description'] != null) description = result['description'];
      if (result['date'] != null) date = result['date'];
      if (result['time'] != null) time = result['time'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: EventAppBar(
        onEdit: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditEventScreen(
                initialTitle: title,
                initialDescription: description,
                initialDate: date,
                initialTime: time,
                initialImage: imagePath ?? "",
              ),
            ),
          );

          if (result != null && result is Map<String, dynamic>) {
            updateEvent(result);
          }
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imagePath != null && imagePath!.isNotEmpty)
              EventImageCard(imagePath: imagePath!),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 20),

            EventDateTimeCard(date: date, time: time),

            const SizedBox(height: 24),

            EventDescriptionSection(description: description),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}