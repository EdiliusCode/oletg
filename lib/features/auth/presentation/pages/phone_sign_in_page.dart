import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../injection/providers.dart';
import 'otp_verification_page.dart';

class PhoneSignInPage extends ConsumerStatefulWidget {
  const PhoneSignInPage({super.key});

  @override
  ConsumerState<PhoneSignInPage> createState() => _PhoneSignInPageState();
}

class _PhoneSignInPageState extends ConsumerState<PhoneSignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _startPhoneVerification() async {
    if (!_formKey.currentState!.validate()) return;

    final rawPhone = _phoneController.text.trim();
    // On ajoute le préfixe Togo +228 si l'utilisateur n'en met pas.
    final phoneNumber =
        rawPhone.startsWith('+') ? rawPhone : '+228$rawPhone';

    final auth = ref.read(firebaseAuthProvider);

    setState(() {
      _isLoading = true;
    });

    try {
      await auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Sur Android, Google peut parfois vérifier automatiquement le code.
          try {
            await auth.signInWithCredential(credential);
          } catch (_) {
            // On ignore ici, l'utilisateur pourra saisir manuellement le code.
          }
        },
        verificationFailed: (FirebaseAuthException e) {
          String errorMessage = 'Erreur lors de l\'envoi du SMS';
          
          if (e.code == 'configuration-not-found' || 
              e.code == 'CONFIGURATION_NOT_FOUND') {
            errorMessage = 'L\'authentification par téléphone n\'est pas activée dans Firebase. '
                'Va dans Firebase Console > Authentication > Sign-in method > Phone et active-la.';
          } else if (e.code == 'invalid-phone-number') {
            errorMessage = 'Numéro de téléphone invalide';
          } else if (e.code == 'too-many-requests') {
            errorMessage = 'Trop de tentatives. Réessaie plus tard.';
          } else {
            errorMessage = 'Erreur : ${e.message ?? e.code}';
          }
          
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                duration: const Duration(seconds: 5),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        codeSent: (String verificationId, int? resendToken) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => OtpVerificationPage(
                phoneNumber: phoneNumber,
                verificationId: verificationId,
              ),
            ),
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          // On ne fait rien de spécial, l'utilisateur peut toujours saisir le code.
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de l\'envoi du SMS : $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connexion'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                Text(
                  'Bienvenue sur Ole TG',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Entre ton numéro de téléphone pour te connecter ou créer un compte.',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Numéro de téléphone',
                    hintText: '9XXXXXXXX',
                    prefixText: '+228 ',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Entre ton numéro';
                    }
                    if (value.trim().length < 8) {
                      return 'Numéro trop court';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _isLoading ? null : _startPhoneVerification,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Continuer'),
                ),
                const SizedBox(height: 16),
                Text(
                  'Tu recevras un SMS avec un code pour confirmer ton numéro.',
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

