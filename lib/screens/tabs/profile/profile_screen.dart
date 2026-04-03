import 'package:flutter/material.dart';
import 'package:my_fitness/screens/tabs/profile/widgets/logout_button.dart' show LogoutButton;
import 'package:my_fitness/screens/tabs/profile/widgets/profile_header.dart' show ProfileHeader;
import '../../../const/colors.dart';
import 'model/user_model.dart';
import 'widgets/info_row.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  
  final UserModel user = UserModel(
    name: "Ujjawal Yadav",
    email: "ujjawalyadav914.com",
    phone: "9651946870",
    gender: "Male",
    weight: "63",
    height: "164",
    age: "22",
    goal: "Weight Loss",
    activity: "Medium",
    image: "", 
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.primaryRed,
        title: const Text("My Profile", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ProfileHeader(user: user),

            const SizedBox(height: 20),

            InfoRow(
              "Weight",
              "${user.weight} kg",
              "Height",
              "${user.height} cm",
            ),

            const SizedBox(height: 10),

            InfoRow("Age", "${user.age} yrs", "Gender", user.gender),

            const SizedBox(height: 10),

            InfoRow("Goal", user.goal, "Activity", user.activity),

            const SizedBox(height: 25),

            LogoutButton(),
          ],
        ),
      ),
    );
  }
}
