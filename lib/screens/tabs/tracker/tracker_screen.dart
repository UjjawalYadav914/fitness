import 'package:flutter/material.dart';
import '../../../const/colors.dart';
import 'model/category_model.dart';
import 'widgets/tracker_category_widget.dart';

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  final List<String> days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  final Map<String, CategoryModel> trackerData = {
    "Morning Workout": CategoryModel(
      icon: Icons.fitness_center,
      color: Colors.red,
    ),
    "Breakfast": CategoryModel(
      icon: Icons.free_breakfast,
      color: Colors.orange,
    ),
    "Lunch": CategoryModel(icon: Icons.lunch_dining, color: Colors.green),
    "Evening Snacks": CategoryModel(icon: Icons.cookie, color: Colors.brown),
    "Dinner": CategoryModel(
      icon: Icons.dinner_dining,
      color: Colors.deepPurple,
    ),
    "Water Intake": CategoryModel(icon: Icons.water_drop, color: Colors.blue),
    "Supplements": CategoryModel(icon: Icons.medication, color: Colors.teal),
  };

  void _showAddBottomSheet(String category) {
    final controller = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Add Item in $category",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: "Enter item name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    setState(() {
                      trackerData[category]!.items.add(
                        TrackerItemModel(title: controller.text.trim()),
                      );
                    });
                  }
                  Navigator.pop(context);
                },
                child: const Text("Add Item"),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.primaryRed,
        title: const Text("Tracker", style: TextStyle(color: Colors.white)),
      ),
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children:
                trackerData.entries.map((entry) {
                  return TrackerCategoryWidget(
                    title: entry.key,
                    category: entry.value,
                    days: days,
                    onAdd: () => _showAddBottomSheet(entry.key),
                    onChanged: () => setState(() {}),
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }
}
