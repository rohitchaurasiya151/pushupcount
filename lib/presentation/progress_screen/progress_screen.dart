 
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:parag_s_application/core/app_export.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
        title: Text(
          "Your Progress",
          style: TextStyle(
            fontSize: 24.fSize,
            color: Color(0xFF1F2F67),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Column(
            children: [
               CircularPercentIndicator(
                radius: 120.0.w,
                lineWidth: 25.0.w,
                percent: 0.6,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "60%",
                      style: TextStyle(
                        fontSize: 46.fSize,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                    Text(
                      "To Goal",
                      style: TextStyle(
                        fontSize: 16.fSize,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF7C7C7C),
                      ),
                    ),
                  ],
                ),
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: Color(0xFF3B82F6),
                backgroundColor: Color(0xFFE5E7EB),
              ),
              SizedBox(height: 32.h),

               Expanded(
                child: GridView.count(
                  crossAxisCount: 2,  
                  mainAxisSpacing: 16.h, 
                  crossAxisSpacing: 16.w,  
                  childAspectRatio: 1.2,  
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _buildStatCard("12", "Current", Color(0xFF000000)),
                    _buildStatCard("18", "Goal", Color(0xFF000000)),
                    _buildStatCard("30", "Weeks Done", Color(0xFF2563EB)),
                    _buildStatCard("10", "Weeks Left", Color(0xFF000000)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, Color textColor) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16.fSize,
              fontWeight: FontWeight.w400,
              color: Color(0xff7C7C7C),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 38.fSize,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
