import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parag_s_application/core/app_export.dart';

class WorkoutReminderScreen extends StatefulWidget {
  const WorkoutReminderScreen({super.key});

  @override
  State<WorkoutReminderScreen> createState() => _WorkoutReminderScreenState();
}

class _WorkoutReminderScreenState extends State<WorkoutReminderScreen> {
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,iconTheme: IconThemeData(color: const Color(0xFF1F2F67),),
        leading: IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back_ios)),
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: Text(
          "Workout Reminders",
          style: TextStyle(
            fontSize: 24.fSize,
            color: const Color(0xFF1F2F67),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Enable notification',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                CupertinoSwitch(
                  value: isSwitched,activeColor: const Color(0xFF2563EB),
                  onChanged: (value) {
                    setState(() {
                      isSwitched = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'You\'ll be reminded on your selected training days & time.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            _buildDayTimeCard('Monday', '8:00 AM'),
            const SizedBox(height: 12),
            _buildDayTimeCard('Wednesday', '8:00 AM'),
            const SizedBox(height: 12),
            _buildDayTimeCard('Friday', '8:00 AM'),
              
          ],
        ),
      ),
    );
  }

  Widget _buildDayTimeCard(String day, String time) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            day,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
