import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../services/auth_service.dart';
import 'auth/login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _authService = AuthService();

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CatppuccinMocha.surface0,
        title: const Text(
          'Logout',
          style: TextStyle(color: CatppuccinMocha.text),
        ),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: CatppuccinMocha.subtext1),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: CatppuccinMocha.overlay1),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Logout',
              style: TextStyle(color: CatppuccinMocha.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _authService.signOut();
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }

  Future<void> _changeEmail() async {
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final newEmail = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CatppuccinMocha.surface0,
        title: const Text(
          'Change Email',
          style: TextStyle(color: CatppuccinMocha.text),
        ),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(color: CatppuccinMocha.text),
            decoration: const InputDecoration(
              labelText: 'New Email',
              hintText: 'Enter new email address',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter an email';
              }
              if (!value.contains('@')) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: CatppuccinMocha.overlay1),
            ),
          ),
          TextButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(context, controller.text.trim());
              }
            },
            child: const Text(
              'Update',
              style: TextStyle(color: CatppuccinMocha.mauve),
            ),
          ),
        ],
      ),
    );

    if (newEmail != null && mounted) {
      try {
        await _authService.updateEmail(newEmail);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Email updated successfully!'),
              backgroundColor: CatppuccinMocha.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to update email: ${e.toString()}'),
              backgroundColor: CatppuccinMocha.red,
            ),
          );
        }
      }
    }
  }

  Future<void> _changePassword() async {
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CatppuccinMocha.surface0,
        title: const Text(
          'Change Password',
          style: TextStyle(color: CatppuccinMocha.text),
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: newPasswordController,
                obscureText: true,
                style: const TextStyle(color: CatppuccinMocha.text),
                decoration: const InputDecoration(
                  labelText: 'New Password',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: confirmPasswordController,
                obscureText: true,
                style: const TextStyle(color: CatppuccinMocha.text),
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                ),
                validator: (value) {
                  if (value != newPasswordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: CatppuccinMocha.overlay1),
            ),
          ),
          TextButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(context, true);
              }
            },
            child: const Text(
              'Update',
              style: TextStyle(color: CatppuccinMocha.mauve),
            ),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      try {
        await _authService.updatePassword(newPasswordController.text);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Password updated successfully!'),
              backgroundColor: CatppuccinMocha.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to update password: ${e.toString()}'),
              backgroundColor: CatppuccinMocha.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CatppuccinMocha.base,
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Account Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: CatppuccinMocha.mauve,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.email, color: CatppuccinMocha.blue),
              title: const Text(
                'Change Email',
                style: TextStyle(color: CatppuccinMocha.text),
              ),
              subtitle: Text(
                _authService.currentUser?.email ?? '',
                style: const TextStyle(color: CatppuccinMocha.subtext1),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: CatppuccinMocha.overlay1),
              onTap: _changeEmail,
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.lock, color: CatppuccinMocha.peach),
              title: const Text(
                'Change Password',
                style: TextStyle(color: CatppuccinMocha.text),
              ),
              subtitle: const Text(
                'Update your password',
                style: TextStyle(color: CatppuccinMocha.subtext1),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: CatppuccinMocha.overlay1),
              onTap: _changePassword,
            ),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'App Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: CatppuccinMocha.mauve,
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: ListTile(
              leading: const Icon(Icons.info, color: CatppuccinMocha.sky),
              title: const Text(
                'About Time Capsule',
                style: TextStyle(color: CatppuccinMocha.text),
              ),
              subtitle: const Text(
                'Version 1.0.0',
                style: TextStyle(color: CatppuccinMocha.subtext1),
              ),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Time Capsule',
                  applicationVersion: '1.0.0',
                  applicationIcon: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: CatppuccinMocha.surface0,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.lock_clock,
                      size: 32,
                      color: CatppuccinMocha.mauve,
                    ),
                  ),
                  children: [
                    const Text(
                      'Send messages to your future self! All messages are locked for 1 year before they can be read.',
                      style: TextStyle(color: CatppuccinMocha.text),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
              onPressed: _logout,
              style: ElevatedButton.styleFrom(
                backgroundColor: CatppuccinMocha.red,
                foregroundColor: CatppuccinMocha.crust,
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Logout'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
