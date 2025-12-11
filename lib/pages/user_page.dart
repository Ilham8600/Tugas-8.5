import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final uid = FirebaseAuth.instance.currentUser!.uid;
  final email = FirebaseAuth.instance.currentUser!.email;

  final nameC = TextEditingController();
  final birthdayC = TextEditingController();
  final phoneC = TextEditingController();
  final instagramC = TextEditingController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // ==============================
  // DATE PICKER UNTUK BIRTHDAY
  // ==============================
  Future<void> pickBirthday() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      birthdayC.text =
          "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      setState(() {});
    }
  }

  // ==============================
  // LOAD PROFILE
  // ==============================
  Future<void> loadProfile() async {
    final DocumentSnapshot<Map<String, dynamic>> doc = await FirebaseFirestore
        .instance
        .collection("users")
        .doc(uid)
        .get();

    if (doc.exists) {
      nameC.text = doc["name"];
      birthdayC.text = doc["birthday"];
      phoneC.text = doc["phone"];
      instagramC.text = doc["instagram"];
    } else {
      FirebaseFirestore.instance.collection("users").doc(uid).set({
        "name": email!.split('@')[0],
        "birthday": "",
        "phone": "",
        "instagram": "",
        "email": email,
      });

      nameC.text = email!.split('@')[0];
    }

    setState(() => isLoading = false);
  }

  // ==============================
  // SAVE PROFILE
  // ==============================
  Future<void> saveProfile() async {
    await FirebaseFirestore.instance.collection("users").doc(uid).update({
      "name": nameC.text,
      "birthday": birthdayC.text,
      "phone": phoneC.text,
      "instagram": instagramC.text,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile updated successfully")),
    );
  }

  // ==============================
  // WIDGET INPUT FIELD
  // ==============================
  Widget buildInput(IconData icon, String label, TextEditingController c) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: c,
              decoration: InputDecoration(
                labelText: label,
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==============================
  // BUILD UI
  // ==============================
  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : Scaffold(
            body: Column(
              children: [
                // HEADER GRADIENT
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 50, bottom: 30),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 45,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, size: 60, color: Colors.grey),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        nameC.text,
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // FORM
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        buildInput(Icons.person, "Name", nameC),

                        // BIRTHDAY PAKAI DATE PICKER
                        GestureDetector(
                          onTap: pickBirthday,
                          child: AbsorbPointer(
                            child: buildInput(
                              Icons.cake,
                              "Birthday",
                              birthdayC,
                            ),
                          ),
                        ),

                        buildInput(Icons.phone, "Phone Number", phoneC),
                        buildInput(Icons.camera_alt, "Instagram", instagramC),

                        // EMAIL READ ONLY
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.email, color: Colors.grey),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  email!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // SAVE PROFILE
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: saveProfile,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Text(
                              "Save Profile",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
