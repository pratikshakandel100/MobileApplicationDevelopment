import 'package:assignment4/model/employee_model.dart';
import 'package:flutter/material.dart';

class EmployeeScreenView extends StatefulWidget {
  const EmployeeScreenView({super.key});

  @override
  State<EmployeeScreenView> createState() => _EmployeeScreenViewState();
}

class _EmployeeScreenViewState extends State<EmployeeScreenView> {
  final _formKey = GlobalKey<FormState>();

  final IDController = TextEditingController();
  final fullNameController = TextEditingController();
  final departmentController = TextEditingController();
  final userNameController = TextEditingController();
  final passwordController = TextEditingController();

  String? selectedGender;

  bool showData = false;

  Employee? emp;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Employee Details")),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          child: Form(
            key: _formKey,

            child: Column(
              spacing: 10,
              children: [
                // Employee ID
                TextFormField(
                  controller: IDController,
                  decoration: InputDecoration(
                    labelText: "Employee ID",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Employee ID is required";
                    }
                    return null;
                  },
                ),

                // Full Name
                TextFormField(
                  controller: fullNameController,
                  decoration: InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Full Name is required";
                    }
                    return null;
                  },
                ),

                // Gender Dropdown
                DropdownButtonFormField<String>(
                  value: selectedGender,
                  decoration: InputDecoration(
                    labelText: "Gender",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  items: ["Male", "Female", "Other"]
                      .map(
                        (gender) => DropdownMenuItem(
                          value: gender,
                          child: Text(gender),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedGender = value;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Gender is required";
                    }
                    return null;
                  },
                ),

                // Department
                TextFormField(
                  controller: departmentController,
                  decoration: InputDecoration(
                    labelText: "Department",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Department is required";
                    }
                    return null;
                  },
                ),

                // Username
                TextFormField(
                  controller: userNameController,
                  decoration: InputDecoration(
                    labelText: "User Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "User Name is required";
                    }
                    return null;
                  },
                ),

                // Password
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password is required";
                    } else if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 30),

                // Buttons (UNCHANGED DESIGN)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Expanded(
                    //   flex: 1,
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //       Navigator.pop(context);
                    //     },
                    //     style: ElevatedButton.styleFrom(
                    //       minimumSize: const Size(50, 50),
                    //       backgroundColor: Colors.purple,
                    //       foregroundColor: Colors.white,
                    //     ),
                    //     child: const Text("Back"),
                    //   ),
                    // ),

                    const SizedBox(width: 10),

                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              emp = Employee(
                                ID: IDController.text,
                                fullName: fullNameController.text,
                                gender: selectedGender!,
                                department: departmentController.text,
                                userName: userNameController.text,
                                password: passwordController.text,
                              );

                              showData = true;
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(50, 50),
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text("Submit"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // SHOW DATA AFTER SUBMIT
                if (showData && emp != null)
                  Card(
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("ID: ${emp!.ID}"),
                          Text("Full Name: ${emp!.fullName}"),
                          Text("Gender: ${emp!.gender}"),
                          Text("Department: ${emp!.department}"),
                          Text("Username: ${emp!.userName}"),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
