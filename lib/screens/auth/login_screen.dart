import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final AuthService authService = AuthService();

  bool isPasswordVisible = false;
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final credential = await authService.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      final user = credential.user;

      if (user == null) {
        throw Exception(
          'Impossible de récupérer votre compte.',
        );
      }

      /*
       * Vérification de l'adresse email.
       */
      if (!user.emailVerified) {
        await authService.logout();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Veuillez vérifier votre adresse email avant de vous connecter.',
            ),
          ),
        );

        return;
      }

      /*
       * Tout est correct.
       * On peut entrer dans ChatFlow.
       */
      if (!mounted) return;

      context.go('/home');
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case 'invalid-credential':
          message =
          'Email ou mot de passe incorrect.';
          break;

        case 'user-not-found':
          message =
          'Aucun compte associé à cet email.';
          break;

        case 'wrong-password':
          message =
          'Mot de passe incorrect.';
          break;

        case 'invalid-email':
          message =
          'Adresse email invalide.';
          break;

        case 'user-disabled':
          message =
          'Ce compte a été désactivé.';
          break;

        default:
          message =
          'Une erreur est survenue lors de la connexion.';
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst(
              'Exception: ',
              '',
            ),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),

                  // =========================
                  // LOGO
                  // =========================

                  Center(
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(
                          136,
                          76,
                          175,
                          79,
                        ),
                        borderRadius:
                        BorderRadius.circular(100),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.chat,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // =========================
                  // TITRE
                  // =========================

                  const Text(
                    'Bienvenue sur ChatFlow',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Connectez-vous pour continuer',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // =========================
                  // EMAIL
                  // =========================

                  TextFormField(
                    controller: emailController,
                    keyboardType:
                    TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      hintText:
                      'Entrez votre email...',
                      prefixIcon:
                      Icon(Icons.email),
                      border:
                      OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'Veuillez entrer votre email';
                      }

                      if (!value.contains('@')) {
                        return 'Veuillez entrer un email valide';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // =========================
                  // MOT DE PASSE
                  // =========================

                  TextFormField(
                    controller: passwordController,
                    obscureText:
                    !isPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Mot de passe',
                      hintText:
                      'Entrez votre mot de passe...',
                      prefixIcon:
                      const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordVisible =
                            !isPasswordVisible;
                          });
                        },
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),
                      border:
                      const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty) {
                        return 'Veuillez entrer votre mot de passe';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // =========================
                  // MOT DE PASSE OUBLIE
                  // =========================

                  Align(
                    alignment:
                    Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        // Nous ajouterons
                        // la récupération du mot
                        // de passe plus tard.
                      },
                      child: const Text(
                        'Mot de passe oublié ?',
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // =========================
                  // CONNEXION
                  // =========================

                  ElevatedButton(
                    onPressed:
                    isLoading ? null : login,
                    style:
                    ElevatedButton.styleFrom(
                      minimumSize:
                      const Size(
                        double.infinity,
                        60,
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                      width: 24,
                      height: 24,
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                        : const Text(
                      'CONNEXION',
                    ),
                  ),

                  const SizedBox(height: 25),

                  // =========================
                  // INSCRIPTION
                  // =========================

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Vous n'avez pas de compte ? ",
                      ),
                      TextButton(
                        onPressed: () {
                          context.push(
                            '/register/step1',
                          );
                        },
                        child: const Text(
                          'Créer un compte',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}