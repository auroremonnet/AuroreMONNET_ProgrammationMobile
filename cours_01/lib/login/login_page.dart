import 'package:cours_01/res/colors.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Login in or sign up',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const EmailFieldWidget(),
            const SizedBox(height: 16),
            ContinueButtonWidget(onPressed: () {}),
            const SizedBox(height: 16),
            const OrSeparatorWidget(),
            const SizedBox(height: 16),
            ContinueWithButtonWidget(
              label: 'Apple',
              iconPath: 'assets/apple_logo.svg',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

///adresse email 
class EmailFieldWidget extends StatelessWidget {
  const EmailFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Champ adresse email');
  }
}

///Bouton Continuer 
class ContinueButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;

  const ContinueButtonWidget({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return const Text('Bouton Continuer');
  }
}

/// or
class OrSeparatorWidget extends StatelessWidget {
  const OrSeparatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Or',
      textAlign: TextAlign.center,
    );
  }
}

/// continuer ave
class ContinueWithButtonWidget extends StatelessWidget {
  final String label;
  final String iconPath;
  final VoidCallback onPressed;

  const ContinueWithButtonWidget({
    super.key,
    required this.label,
    required this.iconPath,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Text('Continuer avec $label');
  }
}
