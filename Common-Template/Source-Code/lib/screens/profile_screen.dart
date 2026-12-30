import 'package:material_ui/material_ui.dart';

import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.initialProfile = UserProfile.demo,
    this.profileService,
    this.authService,
    this.onLogout,
  });

  final UserProfile initialProfile;
  final ProfileService? profileService;
  final AuthService? authService;
  final VoidCallback? onLogout;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _bloodGroupController;
  late TextEditingController _allergiesController;
  late TextEditingController _emergencyNameController;
  late TextEditingController _emergencyPhoneController;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.initialProfile;
    _nameController = TextEditingController(text: p.fullName);
    _phoneController = TextEditingController(text: p.phone);
    _bloodGroupController = TextEditingController(text: p.bloodGroup);
    _allergiesController = TextEditingController(text: p.allergies);
    _emergencyNameController =
        TextEditingController(text: p.emergencyContactName);
    _emergencyPhoneController =
        TextEditingController(text: p.emergencyContactPhone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _bloodGroupController.dispose();
    _allergiesController.dispose();
    _emergencyNameController.dispose();
    _emergencyPhoneController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final updated = widget.initialProfile.copyWith(
      fullName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      bloodGroup: _bloodGroupController.text.trim(),
      allergies: _allergiesController.text.trim(),
      emergencyContactName: _emergencyNameController.text.trim(),
      emergencyContactPhone: _emergencyPhoneController.text.trim(),
    );
    await widget.profileService?.saveProfile(updated);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  Future<void> _logout() async {
    if (widget.authService != null) {
      try {
        await widget.authService!.signOut();
      } catch (_) {}
    }
    if (!mounted) return;
    if (widget.onLogout != null) {
      widget.onLogout!();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Signed out')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.initialProfile;

    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    key: const Key('profile_avatar'),
                    radius: 44,
                    backgroundColor: AppTheme.navy,
                    child: Text(
                      profile.initials,
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    profile.email,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Personal Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 10),
            _field(
              key: const Key('profile_name_field'),
              controller: _nameController,
              label: 'Full name',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 12),
            _field(
              key: const Key('profile_phone_field'),
              controller: _phoneController,
              label: 'Phone number',
              icon: Icons.phone_outlined,
            ),
            const SizedBox(height: 20),
            const Text(
              'Emergency Information',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 10),
            _field(
              key: const Key('profile_blood_field'),
              controller: _bloodGroupController,
              label: 'Blood group',
              icon: Icons.bloodtype_outlined,
            ),
            const SizedBox(height: 12),
            _field(
              key: const Key('profile_allergies_field'),
              controller: _allergiesController,
              label: 'Allergies / Medical notes',
              icon: Icons.medical_information_outlined,
            ),
            const SizedBox(height: 12),
            _field(
              controller: _emergencyNameController,
              label: 'Emergency contact name',
              icon: Icons.contact_phone_outlined,
            ),
            const SizedBox(height: 12),
            _field(
              controller: _emergencyPhoneController,
              label: 'Emergency contact phone',
              icon: Icons.call_outlined,
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: FilledButton(
                key: const Key('save_profile_button'),
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.navy,
                  foregroundColor: AppTheme.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(_saving ? 'Saving...' : 'Save Changes'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
              child: OutlinedButton.icon(
                key: const Key('logout_button'),
                onPressed: _logout,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFDC2626),
                  side: const BorderSide(color: Color(0xFFDC2626)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Log Out'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    Key? key,
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      key: key,
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppTheme.teal),
        filled: true,
        fillColor: AppTheme.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
        ),
      ),
    );
  }
}
