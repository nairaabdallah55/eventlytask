import 'package:flutter/material.dart';
import '../widgets/edit_event_category_selection.dart';
import '../widgets/edit_event_title_field.dart';
import '../widgets/edit_event_description_field.dart';
import '../widgets/edit_event_date_time_section.dart';
import '../widgets/edit_event_button.dart';

class EditEventScreen extends StatefulWidget {
  final String initialTitle;
  final String initialDescription;
  final String initialDate;
  final String initialTime;
  final String initialImage;

  const EditEventScreen({
    super.key,
    this.initialTitle = 'Title',
    this.initialDescription = 'Lorem ipsum dolor sit amet consectetur.',
    this.initialDate = '21 January',
    this.initialTime = '12:12 PM',
    this.initialImage = "",
  });

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late String selectedDate;
  late String selectedTime;
  String selectedImage = "";

  final Map<String, String> categoryImages = {
    "Book Club": "assets/images/book club (1).png",
    "Sport1": "assets/images/Sport1.png",
    "Birthday": "assets/images/Birthday.png",
  };

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.initialTitle);
    descriptionController =
        TextEditingController(text: widget.initialDescription);
    selectedDate = widget.initialDate;
    selectedTime = widget.initialTime;
    selectedImage = widget.initialImage;
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void updateCategory(String category) {
    setState(() {
      selectedImage = categoryImages[category] ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Edit Event',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            if (selectedImage.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    selectedImage,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            const SizedBox(height: 16),

            EditEventCategorySelector(
              onCategorySelected: updateCategory,
            ),

            const SizedBox(height: 20),

            EditEventTitleField(controller: titleController),

            EditEventDescriptionField(controller: descriptionController),

            EditEventDateTimeSection(
              selectedDate: selectedDate,
              selectedTime: selectedTime,
              onDateChanged: (date) => setState(() => selectedDate = date),
              onTimeChanged: (time) => setState(() => selectedTime = time),
            ),

            EditEventButton(
              onPressed: () {
                Navigator.pop(context, {
                  'title': titleController.text,
                  'description': descriptionController.text,
                  'date': selectedDate,
                  'time': selectedTime,
                  'image': selectedImage,
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}