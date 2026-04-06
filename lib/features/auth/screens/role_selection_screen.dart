import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';

class RoleSelectionScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> registerData;

  const RoleSelectionScreen({
    super.key,
    required this.registerData,
  });

  @override
  ConsumerState<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends ConsumerState<RoleSelectionScreen> {
  String? _selectedRole;

  void _completeRegistration() {
    if (_selectedRole == null) return;
    
    if (_selectedRole == 'current' || _selectedRole == 'former') {
      // Need manual verification document upload
      context.push('/verify', extra: {
        ...widget.registerData,
        'role': _selectedRole,
      });
    } else {
      // Aspiring user, can register directly
      ref.read(authProvider.notifier).register(
        name: widget.registerData['name']!,
        email: widget.registerData['email']!,
        password: widget.registerData['password']!,
        role: _selectedRole!,
      );
      // Wait for auth provider to finish, the router will automatically redirect
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Path'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Who are you?',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Select your role to personalize the experience.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),
              
              Expanded(
                child: ListView(
                  children: [
                    _RoleCard(
                      title: 'Aspiring',
                      description: 'Planning to go on an exchange.',
                      iconPath: 'assets/images/globe.png',
                      isSelected: _selectedRole == 'aspiring',
                      onTap: () => setState(() => _selectedRole = 'aspiring'),
                    ),
                    const SizedBox(height: 16),
                    _RoleCard(
                      title: 'Current',
                      description: 'Currently on my exchange year.',
                      iconPath: 'assets/images/airplane.png',
                      isSelected: _selectedRole == 'current',
                      onTap: () => setState(() => _selectedRole = 'current'),
                    ),
                    const SizedBox(height: 16),
                    _RoleCard(
                      title: 'Former',
                      description: 'I have already completed my exchange.',
                      iconPath: 'assets/images/house.png',
                      isSelected: _selectedRole == 'former',
                      onTap: () => setState(() => _selectedRole = 'former'),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _selectedRole == null || authState.isLoading ? null : _completeRegistration,
                child: authState.isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Complete Sign Up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final String description;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.description,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderColor = isSelected ? theme.colorScheme.primary : Colors.black.withOpacity(0.05);
    final bgColor = isSelected ? theme.colorScheme.primary.withOpacity(0.05) : Colors.white;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
        ),
        child: Row(
          children: [
            Image.asset(
              iconPath,
              width: 50,
              height: 50,
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: theme.colorScheme.primary),
          ],
        ),
      ),
    );
  }
}
