import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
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
  String? _imagePath;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() => _imagePath = image.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error selecting image: $e')),
        );
      }
    }
  }

  void _completeRegistration({bool skip = false}) {
    ref.read(authProvider.notifier).register(
      name: widget.registerData['name']!,
      email: widget.registerData['email']!,
      password: widget.registerData['password']!,
      role: widget.registerData['role']!,
      documentPath: skip ? null : _imagePath,
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final role = widget.registerData['role'] ?? 'aspiring';

    String title = 'Upload Proof';
    String description = 'To maintain a safe community, we require proof of your exchange. Our team will review this.';
    String docType = 'Document';

    if (role == 'current') {
      title = 'Student Verification';
      description = 'Please upload a photo of your Student ID or Admission Letter for the current exchange year.';
      docType = 'Student ID / Admission Letter';
    } else if (role == 'former') {
      title = 'Alumni Verification';
      description = 'Please upload a photo of your Certificate of Completion or Alumni ID.';
      docType = 'Completion Certificate';
    } else {
      title = 'Profile Verification';
      description = 'Optionally upload a proof of identity or interest to gain early trust in the community.';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify Status'),
        actions: [
          TextButton(
            onPressed: authState.isLoading ? null : () => _completeRegistration(skip: true),
            child: const Text('Skip'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 48),
              
              GestureDetector(
                onTap: authState.isLoading ? null : _pickImage,
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _imagePath != null ? Theme.of(context).colorScheme.primary : Colors.grey.shade300,
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _imagePath != null ? Icons.check_circle : Icons.upload_file,
                          size: 48,
                          color: _imagePath != null ? Theme.of(context).colorScheme.primary : Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _imagePath != null ? 'Document Selected' : 'Tap to Browse Files',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: _imagePath != null ? Theme.of(context).colorScheme.primary : Colors.grey,
                          ),
                        ),
                        if (_imagePath != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              _imagePath!.split('/').last,
                              style: Theme.of(context).textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              
              const Spacer(),
              ElevatedButton(
                onPressed: _imagePath == null || authState.isLoading ? null : () => _completeRegistration(skip: false),
                child: authState.isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text('Submit & Sign Up'),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: authState.isLoading ? null : () => _completeRegistration(skip: true),
                child: const Text('Finish without Document'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
