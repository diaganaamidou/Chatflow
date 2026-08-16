import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../providers/registration_provider.dart';

class RegisterStep2Screen extends ConsumerStatefulWidget {
  const RegisterStep2Screen({super.key});

  @override
  ConsumerState<RegisterStep2Screen> createState() =>
      _RegisterStep2ScreenState();
}

class _RegisterStep2ScreenState
    extends ConsumerState<RegisterStep2Screen> {
  final phoneController = TextEditingController();

  String selectedCountry = 'Mali';
  String selectedCountryCode = '+223';

  final List<Map<String, String>> countries = [
    {
      'name': 'Mali',
      'code': '+223',
    },
    {
      'name': 'Guinée',
      'code': '+224',
    },
    {
      'name': 'Côte d’Ivoire',
      'code': '+225',
    },
    {
      'name': 'Ghana',
      'code': '+233',
    },
    {
      'name': 'Burkina Faso',
      'code': '+226',
    },
    {
      'name': 'Sénégal',
      'code': '+221',
    },
  ];

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  void continueRegistration() {
    if (phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Veuillez entrer votre numéro de téléphone.',
          ),
        ),
      );

      return;
    }

    ref.read(registrationProvider.notifier).setStep2(
      country: selectedCountry,
      countryCode: selectedCountryCode,
      phoneNumber: phoneController.text.trim(),
    );

    context.push('/register/step3');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),

              const Text(
                'Étape 2',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 70),

              DropdownButtonFormField<String>(
                value: selectedCountry,
                decoration: const InputDecoration(
                  labelText: 'Pays',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(15),
                    ),
                  ),
                ),
                items: countries.map((country) {
                  return DropdownMenuItem<String>(
                    value: country['name'],
                    child: Text(
                      '${country['name']} (${country['code']})',
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value == null) return;

                  final country = countries.firstWhere(
                        (element) => element['name'] == value,
                  );

                  setState(() {
                    selectedCountry = country['name']!;
                    selectedCountryCode = country['code']!;
                  });
                },
              ),

              const SizedBox(height: 25),

              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Numéro de téléphone',
                  prefixText: '$selectedCountryCode  ',
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 200),

              ElevatedButton(
                onPressed: continueRegistration,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(
                    double.infinity,
                    55,
                  ),
                ),
                child: const Text(
                  'Continuer',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}