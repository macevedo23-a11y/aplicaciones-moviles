import 'package:flutter/material.dart';
import 'custom_input.dart';
import 'custom_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final correoController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomInput(
              text: "Correo electrónico",
              label: "Correo",
              controller: correoController,
            ),
            CustomInput(
              text: "Contraseña",
              label: "Contraseña",
              controller: passwordController,
              isPassword: true,
            ),
            const SizedBox(height: 20),
            CustomButton(
              texto: "Iniciar sesión",
              colorFondo: const Color(0xFFFF69B4),
              onPressed: () {
                debugPrint("Correo: ${correoController.text}");
                debugPrint("Contraseña: ${passwordController.text}");
              },
            ),
            const SizedBox(height: 10),
            CustomButton(
              texto: "Volver",
              colorFondo: Colors.grey,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
