import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? _image;
  String name = "Apexcify Technologys";
  String email = "apexcifytechnologys@gmail.com";
  String bio =
      "Apexcify Technologies is a trusted digital solutions partner empowering businesses with creative, reliable, and innovative digital experiences.";

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  void _navigateToEditProfile() async {
    final updatedData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(
          currentName: name,
          currentEmail: email,
          currentBio: bio,
          currentImage: _image,
        ),
      ),
    );

    if (updatedData != null) {
      setState(() {
        name = updatedData["name"];
        email = updatedData["email"];
        bio = updatedData["bio"];
        _image = updatedData["image"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        title: Text("Profile",
            style: GoogleFonts.poppins(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.blueAccent,
                      backgroundImage: _image != null
                          ? FileImage(_image!)
                          : const AssetImage("assets/default_avatar.png")
                      as ImageProvider,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(name,
                      style: GoogleFonts.poppins(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(email,
                      style: GoogleFonts.poppins(
                          fontSize: 14, color: Colors.grey[600])),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // About Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text("About Us",
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                bio,
                style: GoogleFonts.poppins(fontSize: 14, height: 1.5),
              ),
            ),
            const SizedBox(height: 20),

            // Services Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Services",
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 10),
            _buildServiceTile(Icons.computer, "Software Development"),
            _buildServiceTile(Icons.phone_android, "Mobile App Development"),
            _buildServiceTile(Icons.web, "Web Development"),
            _buildServiceTile(Icons.cloud, "Cloud Solutions"),
            _buildServiceTile(Icons.security, "Cybersecurity Services"),
            _buildServiceTile(Icons.design_services, "UI/UX Design"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: _navigateToEditProfile,
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }

  Widget _buildServiceTile(IconData icon, String title) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent, size: 28),
        title: Text(title,
            style: GoogleFonts.poppins(
                fontSize: 15, fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios,
            color: Colors.grey, size: 18),
      ),
    );
  }
}
