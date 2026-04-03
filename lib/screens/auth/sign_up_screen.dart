import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../const/colors.dart';
import '../tabs/main_tab_screen.dart';
import 'widgets/custom_textfield.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String? selectedGender;
  List<String> genderList = ['Male', 'Female', 'Other'];
  String? selectedGoal;

  File? _image;
  final _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryRed,
        title: const Text('Sign Up', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              const Text(
                'Personal Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: pickImage,
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: const Color.fromARGB(
                          255,
                          224,
                          229,
                          233,
                        ),
                        backgroundImage:
                            _image != null ? FileImage(_image!) : null,
                        child:
                            _image == null
                                ? const Icon(
                                  Icons.camera_alt_outlined,
                                  size: 30,
                                  color: Colors.grey,
                                )
                                : null,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Upload Photo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextfield(
                    hintText: 'Name',
                    keyboardType: TextInputType.name,
                  ),

                  SizedBox(height: 10),
                  CustomTextfield(
                    hintText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                  ),

                  SizedBox(height: 10),
                  CustomTextfield(
                    hintText: 'Phone',
                    keyboardType: TextInputType.phone,
                  ),

                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: selectedGender,
                    hint: const Text('Select Gender'),
                    items:
                        genderList.map((gender) {
                          return DropdownMenuItem<String>(
                            value: gender,
                            child: Text(gender),
                          );
                        }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value;
                      });
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextfield(
                          hintText: 'Weight(Kg)',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: CustomTextfield(
                          hintText: 'Height(cm)',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),
                  CustomTextfield(
                    hintText: 'Age',
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),

              SizedBox(height: 14),
              Text(
                'Fitness Goal',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),
              Column(
                children: [
                  Row(
                    children: [
                      Radio<String>(
                        value: 'Weight Gain',
                        groupValue: selectedGoal,
                        onChanged: (value) {
                          setState(() => selectedGoal = value);
                        },
                      ),
                      const Text('Weight Gain'),
                    ],
                  ),

                  Row(
                    children: [
                      Radio<String>(
                        value: 'Weight Loss',
                        groupValue: selectedGoal,
                        onChanged: (value) {
                          setState(() => selectedGoal = value);
                        },
                      ),
                      const Text('Weight Loss'),
                    ],
                  ),

                  Row(
                    children: [
                      Radio<String>(
                        value: 'Cutting',
                        groupValue: selectedGoal,
                        onChanged: (value) {
                          setState(() => selectedGoal = value);
                        },
                      ),
                      const Text('Cutting'),
                    ],
                  ),

                  Row(
                    children: [
                      Radio<String>(
                        value: 'Maintain',
                        groupValue: selectedGoal,
                        onChanged: (value) {
                          setState(() => selectedGoal = value);
                        },
                      ),
                      const Text('Maintain'),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 24),
              Text(
                'Activity Level',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Radio<String>(
                        value: 'Low',
                        groupValue: selectedGoal,
                        onChanged: (value) {
                          setState(() => selectedGoal = value);
                        },
                      ),
                      const Text('Low'),
                    ],
                  ),

                  Row(
                    children: [
                      Radio<String>(
                        value: 'Medium',
                        groupValue: selectedGoal,
                        onChanged: (value) {
                          setState(() => selectedGoal = value);
                        },
                      ),
                      const Text('Medium'),
                    ],
                  ),

                  Row(
                    children: [
                      Radio<String>(
                        value: 'High',
                        groupValue: selectedGoal,
                        onChanged: (value) {
                          setState(() => selectedGoal = value);
                        },
                      ),
                      const Text('High'),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 20),
              SizedBox(
                height: 56,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MainTabScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryRed,
                    foregroundColor: Colors.white,
                    elevation: 6,
                    shadowColor: const Color.fromARGB(
                      255,
                      20,
                      230,
                      230,
                    ).withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
