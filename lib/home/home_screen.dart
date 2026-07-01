import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../auth/controller/auth_controller.dart';
import '../auth/screen/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final AuthController controller = Get.find<AuthController>();

    final user = controller.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
        actions: [

          IconButton(
            onPressed: () async {

              await controller.logout();

              Get.offAll(() => LoginScreen());

            },
            icon: const Icon(Icons.logout),
          )

        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            if (user?.photoURL != null)
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(user!.photoURL!),
              ),

            const SizedBox(height: 20),

            Text(
              user?.displayName ?? "",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              user?.email ?? "",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              user?.uid ?? "",
              textAlign: TextAlign.center,
            ),

          ],
        ),
      ),
    );
  }
}