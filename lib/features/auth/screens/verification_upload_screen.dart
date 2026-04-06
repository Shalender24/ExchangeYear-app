import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';

class VerificationUploadScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> registerData;

  const VerificationUploadScreen({
    super.key,
    required this.registerData,
  });

  @override
  ConsumerState<VerificationUploadScreen> createState() => _VerificationUploadScreenState();
}

class _VerificationUploadScreenState extends ConsumerState<VerificationUploadScreen> {
  bool _uploaded = false;

  void _completeRegistration() {
    ref.read(authProvider.notifier).register(
      name: widget.registerData['name']!,
      email: widget.registerData['email']!,
      password: widget.registerData['password']!,
      role: widget.registerData['role']!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify Status'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Upload Proof',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 8),
              Text(
                'To maintain a safe community, we require proof of your exchange (e.g., acceptance letter, visa). Our team will review this.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 48),
              
              GestureDetector(
                onTap: () {
                  setState(() => _uploaded = true); // Mock upload
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Document selected.')),
                  );
                },
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _uploaded ? Theme.of(context).colorScheme.primary : Colors.grey.shade300,
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _uploaded ? Icons.check_circle : Icons.upload_file,
                          size: 48,
                          color: _uploaded ? Theme.of(context).colorScheme.primary : Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _uploaded ? 'Document Uploaded' : 'Tap to Browse Files',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: _uploaded ? Theme.of(context).colorScheme.primary : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              const Spacer(),
              ElevatedButton(
                onPressed: !_uploaded || authState.isLoading ? null : _completeRegistration,
                child: authState.isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Submit & Sign Up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
