// ignore_for_file: unused_import

import 'dart:io';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' show basename;
import 'package:your_wardrobe/shared/colores.dart';
import 'package:your_wardrobe/shared/data_from_firestore.dart';
import 'package:your_wardrobe/shared/user_img_from_firestore.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final credential = FirebaseAuth.instance.currentUser;
  File? imgPath;
  String? imgName;
  bool isUploading = false;

  CollectionReference users = FirebaseFirestore.instance.collection('userSSS');

  uploadImage2Screen() async {
    final pickedImg =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    try {
      if (pickedImg != null) {
        setState(() {
          imgPath = File(pickedImg.path);
          imgName =
              "${DateTime.now().millisecondsSinceEpoch}_${basename(pickedImg.path)}";
        });
      } else {
        print("No image selected");
      }
    } catch (e) {
      print("Error => $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      appBar: AppBar(
        backgroundColor: pinkCol,
        title: const Text("Profile", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (!mounted) return;
              Navigator.pop(context);
            },
            icon: const Icon(Icons.logout, color: Colors.white),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Picture
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[200],
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: ClipOval(
                      child: imgPath == null
                          ? const ImgUser()
                          : Image.file(
                              imgPath!,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async {
                        await uploadImage2Screen();
                        if (imgPath != null) {
                          setState(() => isUploading = true);
                          try {
                            final storageRef = FirebaseStorage.instance
                                .ref("users-imgs/$imgName");
                            await storageRef.putFile(imgPath!);
                            String url = await storageRef.getDownloadURL();
                            await users.doc(credential!.uid).update({
                              "imgLink": url,
                            });
                          } catch (e) {
                            print("Upload failed: $e");
                          }
                          setState(() => isUploading = false);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.blueAccent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (isUploading) const CircularProgressIndicator(),

            // Info from Auth
            const SizedBox(height: 25),
            _sectionTitle("Account Information"),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email, color: Colors.blueAccent),
                    title: Text(credential!.email ?? "No email"),
                  ),
                  ListTile(
                    leading: const Icon(Icons.date_range, color: Colors.green),
                    title: Text(
                      "Created: ${DateFormat("MMMM d, y").format(credential!.metadata.creationTime!)}",
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.access_time, color: Colors.orange),
                    title: Text(
                      "Last Sign-in: ${DateFormat("MMMM d, y").format(credential!.metadata.lastSignInTime!)}",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: pinkCol,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                credential!.delete();
                Navigator.pop(context);
              },
              icon: const Icon(Icons.delete,color: Colors.white),
              label: const Text("Delete Account",style: TextStyle(color: Colors.white)),),
            

            const SizedBox(height: 25),
            _sectionTitle("Additional Info"),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: GetDataFromFirestore(documentId: credential!.uid),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}