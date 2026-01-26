import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cours_01/res/colors.dart'; 

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Fond blanc comme sur la maquette
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Log in or sign up',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            const EmailFieldWidget(),
            const SizedBox(height: 24),
            
            // btn continuer
            ContinueButtonWidget(onPressed: () {
              print("Continue pressed");
            }),
            
            const SizedBox(height: 24),
            
            // or
            const OrSeparatorWidget(),
            const SizedBox(height: 24),
            
            // btn continuer avec...
            ContinueWithButtonWidget(
              label: 'Apple',
              iconPath: 'assets/apple_logo.svg',
              onPressed: () {},
            ),
            const SizedBox(height: 12),
            ContinueWithButtonWidget(
              label: 'Google',
              iconPath: 'assets/google_logo.svg',
              onPressed: () {},
            ),
            const SizedBox(height: 12),
            ContinueWithButtonWidget(
              label: 'Facebook',
              iconPath: 'assets/facebook_logo.svg',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

//email
class EmailFieldWidget extends StatelessWidget {
  const EmailFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      autofocus: false, 
      style: const TextStyle(
        color: AppColors.textPrimary, // Demandé : couleur textPrimary
        fontSize: 16,
      ),
      decoration: InputDecoration(
        // Demandé : Icône préfixe
        prefixIcon: const Icon(
          Icons.email_outlined,
          color: AppColors.textPrimary,
        ),
        // Demandé : Hint text et style
        hintText: 'Email Address',
        hintStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        // Demandé : Bordure activée (repos)
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Radius 12
          borderSide: const BorderSide(
            color: AppColors.inputFieldInactiveBackground, // Couleur inactive
          ),
        ),
        // Demandé : Bordure focus
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // Radius 12
          borderSide: const BorderSide(
            color: AppColors.inputFieldActiveBackground, // Couleur active
            width: 2,
          ),
        ),
      ),
    );
  }
}
//widget continuer
class ContinueButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;

  const ContinueButtonWidget({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
      return SizedBox(
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.buttonPrimaryBackground,
          foregroundColor: AppColors.buttonPrimaryText,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: const Text('Continue'),
      ),
    );
  }
}
//widget or
class OrSeparatorWidget extends StatelessWidget {
  const OrSeparatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.divider, thickness: 1),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Or',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          child: Divider(color: AppColors.divider, thickness: 1),
        ),
      ],
    );
  }
}
//widget continuer aevc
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
    return SizedBox(
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.textPrimary,
          side: const BorderSide(color: AppColors.divider),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.zero, 
        ),
        
        child: Stack(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: SvgPicture.asset(
                  iconPath,
                  width: 24,
                  height: 24,
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                'Continue with $label',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}