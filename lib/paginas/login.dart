import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../firebase_options.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const LoginApp());
}


class LoginApp extends StatelessWidget {
  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aspira Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginScreen(),
      routes: {
        '/home': (context) => HomeScreen(),
      },
    );
  }
}



class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _emailError;
  String? _passwordError;

  void _acceder() async {
    final ctx = context;
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Validaciones básicas
    setState(() {
      _emailError = null;
      _passwordError = null;
    });
    // Validación de email
    if (email.isEmpty) {
      setState(() {
        _emailError = 'Por favor ingresa tu correo.';
      });
      return;
    }
    final emailRegex = RegExp(r'^\S+@\S+\.\S+$');
    if (!emailRegex.hasMatch(email)) {
      setState(() {
        _emailError = 'Ingresa un correo válido.';
      });
      return;
    }
    // Validación de password
    if (password.isEmpty) {
      setState(() {
        _passwordError = 'Por favor ingresa tu contraseña.';
      });
      return;
    }
    if (password.length < 6) {
      setState(() {
        _passwordError = 'La contraseña debe tener al menos 6 caracteres.';
      });
      return;
    }

    String message = '';
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (!mounted) return;
      Fluttertoast.showToast(
        msg: 'Inicio de sesión exitoso',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.SNACKBAR,
        backgroundColor: const Color(0xFFFD7400), // App Orange
        textColor: Colors.white,
        fontSize: 15.0,
      );
      Navigator.pushReplacementNamed(ctx, '/home');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        message = 'No se encontró un usuario con ese correo.';
      } else if (e.code == 'wrong-password') {
        message = 'La contraseña proporcionada es incorrecta.';
      } else if (e.code == 'invalid-email') {
        message = 'El correo electrónico no es válido.';
      } else if (e.code == 'user-disabled') {
        message = 'La cuenta de usuario está deshabilitada.';
      } else {
        message = 'Error: ${e.message ?? e.code}';
      }
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.SNACKBAR,
        backgroundColor: const Color(0xFF512DA8), // Deep Purple
        textColor: Colors.white,
        fontSize: 15.0,
      );
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Ocurrió un error inesperado. Intenta de nuevo.',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.SNACKBAR,
        backgroundColor: const Color(0xFF512DA8), // Deep Purple
        textColor: Colors.white,
        fontSize: 15.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/fondo.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 180,
                  height: 180,
                  child: Image.asset(
                    'assets/images/logocompleto 1.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 32),
                Container(
                  width: 300,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Correo',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (_emailError != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          _emailError!,
                          style: const TextStyle(color: Color(0xFFFD7400), fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ],
                      const SizedBox(height: 4),
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (_) {
                          if (_emailError != null) {
                            setState(() => _emailError = null);
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Contraseña',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (_passwordError != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          _passwordError!,
                          style: const TextStyle(color: Color(0xFFFD7400), fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ],
                      const SizedBox(height: 4),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (_) {
                          if (_passwordError != null) {
                            setState(() => _passwordError = null);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 220,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _acceder,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFD7400),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Acceder',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

