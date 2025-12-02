import 'package:flutter/material.dart';
import 'custom_input.dart';
import 'custom_button.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nombreController = TextEditingController();
    final apellidoPController = TextEditingController();
    final apellidoMController = TextEditingController();
    final correoController = TextEditingController();
    final telefonoController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmarController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomInput(
              text: "Nombre",
              label: "Nombre",
              controller: nombreController,
            ),
            CustomInput(
              text: "Apellido paterno",
              label: "Apellido paterno",
              controller: apellidoPController,
            ),
            CustomInput(
              text: "Apellido materno",
              label: "Apellido materno",
              controller: apellidoMController,
            ),
            CustomInput(
              text: "Correo",
              label: "Correo electrónico",
              controller: correoController,
            ),
            CustomInput(
              text: "Teléfono",
              label: "Teléfono",
              controller: telefonoController,
              keyboardType: TextInputType.phone,
            ),
            CustomInput(
              text: "Contraseña",
              label: "Contraseña",
              controller: passwordController,
              isPassword: true,
            ),
            CustomInput(
              text: "Confirmar contraseña",
              label: "Confirmar contraseña",
              controller: confirmarController,
              isPassword: true,
            ),
            const SizedBox(height: 20),
            CustomButton(
              texto: "Registrar",
              colorFondo: const Color(0xFFFF69B4),
              onPressed: () {
                debugPrint("Registro completado");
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
