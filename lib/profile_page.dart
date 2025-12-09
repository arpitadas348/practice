import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController nameController = TextEditingController();
  String name = "";
  String? errorMsg;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Page"),
        backgroundColor: Color.fromARGB(255, 147, 5, 95),
      ),
      body: Center(
        child: SizedBox(
          height: 600,
          width: 600,
          child: Card(
            color: Color.fromARGB(255, 128, 116, 124),
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                children: [
                  TextFormField(
                    controller: nameController, // FIXED
                    keyboardType: TextInputType.text,
                    onChanged: (value) {
                      name = nameController.text;
                      setState(() {});
                    },
                    onFieldSubmitted: (value) {
                      if (nameController.text.isEmpty) {
                        errorMsg = "Name cannot be empty";
                      } else {
                        name = nameController.text;
                      }
                      name = nameController.text;
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      errorText: errorMsg,
                      labelText: "Name",
                      hintText: "Enter your name",
                      prefixIcon: Icon(Icons.person),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color.fromARGB(255, 87, 248, 73),
                        ),
                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {}); // refresh UI
                    },
                    child: Text("Submit"),
                  ),
                  SizedBox(height: 20),
                  Text("Name is : ${nameController.text}"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}