import 'package:flutter/material.dart';

import '../../../const/colors.dart';
import 'widgets/dashboard_item.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.primaryRed,
        title: const Text("Dashboard", style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              DashboardItem(
                title: 'PROFILE',
                subtitle: '25 yrs | 183 cm',
                lasttitle: '''6'0" Male Profile''',
                icon: Icons.gps_fixed,
                color: Colors.grey,
              ),
              DashboardItem(
                title: 'MAINTENANCE',
                subtitle: '2666 kcal',
                lasttitle: 'Daily energy needed',
                icon: Icons.local_fire_department,
                color: Color.fromARGB(255, 240, 106, 17),
              ),
              DashboardItem(
                title: 'WEIGHT LOST',
                subtitle: '0.5 kg',
                lasttitle: 'From 92kg start',
                icon: Icons.arrow_downward,
                color: Colors.green,
              ),
    
              DashboardItem(
                title: 'GOAL GAP',
                subtitle: '6.5 kg',
                lasttitle: 'To reach 85kg',
                icon: Icons.track_changes,
                color: Colors.purple,
              ),
    
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.balance, size: 14, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(
                          'GOAL COMPLETION',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
    
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 0.07,
                        minHeight: 10,
                        color: Colors.green,
                        backgroundColor: Colors.grey.shade100,
                      ),
                    ),
    
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('92kg', style: TextStyle(fontSize: 14)),
                        Text('7% Achieved', style: TextStyle(fontSize: 14)),
                        Text('85kg', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
