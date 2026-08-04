// screen/signup_page.dart
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;

class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  bool hidePassword = true;
  PlatformFile? pickedFile;
  bool isLoading = false;

  // Cloudinary
  final cloudName = 'dka9k7gia';
  final uploadPreset = 'touristy';

  Future<String?> uploadToCloudinary(File file, String userId) async {
    try {
      final url = Uri.parse(
        'https://api.cloudinary.com/v1_1/$cloudName/auto/upload',
      );
      final request = http.MultipartRequest('POST', url);
      request.fields['upload_preset'] = uploadPreset;
      request.fields['folder'] = 'journey_app/users/$userId';
      request.files.add(await http.MultipartFile.fromPath('file', file.path));

      final response = await request.send();
      final respStr = await response.stream.bytesToString();
      if (response.statusCode == 200) {
        final jsonResp = json.decode(respStr);
        return jsonResp['secure_url'];
      }
      return null;
    } catch (e) {
      print("Upload Exception: $e");
      return null;
    }
  }

  Future<void> registerUser() async {
    if (!_formKey.currentState!.validate()) return;
    if (pickedFile == null) {
      showErrorDialog("Please upload an identity image.");
      return;
    }

    setState(() => isLoading = true);

    try {
      UserCredential user = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );

      String? fileUrl;
      if (pickedFile != null) {
        fileUrl = await uploadToCloudinary(
          File(pickedFile!.path!),
          user.user!.uid,
        );
      }

      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.user!.uid)
          .set({
            "name": nameController.text.trim(),
            "email": emailController.text.trim(),
            "phone": phoneController.text.trim(),
            "address": addressController.text.trim(),
            "profileImage": null,
            "idDocument": fileUrl,
            "createdAt": FieldValue.serverTimestamp(),
          });

      showSuccessDialog("Account created successfully!");
    } on FirebaseAuthException catch (e) {
      String errorMessage = "";
      if (e.code == "email-already-in-use") {
        errorMessage = "This email is already in use.";
      } else if (e.code == "weak-password") {
        errorMessage = "Password is too weak. Minimum 6 characters.";
      } else if (e.code == "invalid-email") {
        errorMessage = "Invalid email format.";
      } else {
        errorMessage = "Registration failed: ${e.message}";
      }
      showErrorDialog(errorMessage);
    } catch (e) {
      showErrorDialog("An unexpected error occurred: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  void showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Success"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  InputDecoration inputStyle(
    String label,
    IconData icon, {
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.blue),
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.blue),
        borderRadius: BorderRadius.circular(13),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.blue, width: 3),
        borderRadius: BorderRadius.circular(13),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Sign Up",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () async {
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
                      withData: true,
                    );
                    if (result != null) {
                      final file = result.files.first;
                      setState(() => pickedFile = file);
                    }
                  },
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue.shade100,
                    backgroundImage:
                        pickedFile != null && pickedFile!.extension != 'pdf'
                        ? FileImage(File(pickedFile!.path!))
                        : null,
                    child: pickedFile == null
                        ? Icon(Icons.add_a_photo, size: 30, color: Colors.blue)
                        : pickedFile!.extension == 'pdf'
                        ? Icon(
                            Icons.picture_as_pdf,
                            size: 30,
                            color: Colors.red,
                          )
                        : null,
                  ),
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: nameController,
                  decoration: inputStyle("Name", Icons.person),
                  validator: (v) => v!.isEmpty ? "Enter name" : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: emailController,
                  decoration: inputStyle("Email", Icons.email),
                  validator: (v) => v!.contains("@") ? null : "Invalid email",
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: inputStyle(
                    "Password",
                    Icons.lock,
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.blue,
                      ),
                      onPressed: () =>
                          setState(() => hidePassword = !hidePassword),
                    ),
                  ),
                  validator: (v) => v!.length < 6 ? "Min 6 characters" : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.number,
                  decoration: inputStyle("Phone", Icons.phone),
                  validator: (v) {
                    if (v == null || v.isEmpty) return "Phone required";
                    if (!RegExp(r'^\d{10}$').hasMatch(v))
                      return "Phone must be 10 digits";
                    return null;
                  },
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: addressController,
                  decoration: inputStyle("Address", Icons.home),
                ),
                SizedBox(height: 20),
                isLoading
                    ? CircularProgressIndicator(color: Colors.blue)
                    : ElevatedButton(
                        onPressed: registerUser,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          minimumSize: Size(double.infinity, 50),
                        ),
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                SizedBox(height: 12),
                TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/login'),
                  child: Text("Already have an account? Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
