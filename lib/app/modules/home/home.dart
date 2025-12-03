import 'package:final_exam/widgets/router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../auth/controller/auth_controller.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = AuthController.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            context.go(registerRoute);
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Foto Profil
              CircleAvatar(
                radius: 50,
                backgroundImage: authController.currentUser.avatar != null && authController.currentUser.avatar!.isNotEmpty
                    ? NetworkImage(authController.currentUser.avatar!)
                    : null,
                backgroundColor: Colors.grey[200],
                child: authController.currentUser.avatar == null || authController.currentUser.avatar!.isEmpty
                    ? Icon(Icons.person, size: 50, color: Colors.grey[600])
                    : null,
              ),
              const SizedBox(height: 20),
              
              // Nama
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.person, color: Colors.blue[600]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Nama: ${authController.currentUser.name}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              
              // Email
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.email, color: Colors.green[600]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Email: ${authController.currentUser.email}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              
              // ID User
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.fingerprint, color: Colors.orange[600]),
                      const SizedBox(width: 12),
                      Text(
                        'ID: ${authController.currentUser.id}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Status Email Verification (jika ada)
              if (authController.currentUser.emailVerifiedAt != null)
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.verified, color: Colors.green[600]),
                        const SizedBox(width: 12),
                        Text(
                          'Email Terverifikasi',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.green[600]),
                        ),
                      ],
                    ),
                  ),
                ),
              
              // Google ID (jika login dengan Google)
              if (authController.currentUser.googleId != null)
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.login, color: Colors.red[600]),
                        const SizedBox(width: 12),
                        Text(
                          'Login dengan Google',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 30),
              
              // Tombol Logout
              ElevatedButton.icon(
                onPressed: () {
                  // Tambahkan fungsi logout nanti
                  context.go(registerRoute);
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[400],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}