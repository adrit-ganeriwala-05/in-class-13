import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../main.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  final AuthService _authService = AuthService();
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim =
        CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
            begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(
            CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _signOut() async {
    await _authService.signOut();
  }

  void _showChangePasswordDialog() {
    final formKey = GlobalKey<FormState>();
    final newPassController = TextEditingController();
    final confirmPassController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        String? errorMsg;
        bool loading = false;
        bool obscure = true;

        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            final scheme = Theme.of(ctx).colorScheme;
            return Dialog(
              backgroundColor: scheme.surface,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: scheme.outline, width: 1)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: scheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.key_rounded,
                              color: scheme.primary, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Text('Change Password',
                            style: Theme.of(ctx).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Form(
                      key: formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: newPassController,
                            obscureText: obscure,
                            style: TextStyle(
                                color: scheme.onSurface, fontSize: 15),
                            decoration: InputDecoration(
                              labelText: 'New password',
                              prefixIcon: Icon(Icons.lock_outline_rounded,
                                  color:
                                      scheme.onSurface.withOpacity(0.4),
                                  size: 20),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscure
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  size: 20,
                                  color: scheme.onSurface.withOpacity(0.4),
                                ),
                                onPressed: () =>
                                    setDialogState(() => obscure = !obscure),
                              ),
                            ),
                            validator: (val) {
                              if (val == null || val.isEmpty)
                                return 'Password is required';
                              if (val.length < 6)
                                return 'Must be at least 6 characters';
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: confirmPassController,
                            obscureText: obscure,
                            style: TextStyle(
                                color: scheme.onSurface, fontSize: 15),
                            decoration: InputDecoration(
                              labelText: 'Confirm new password',
                              prefixIcon: Icon(Icons.lock_outline_rounded,
                                  color:
                                      scheme.onSurface.withOpacity(0.4),
                                  size: 20),
                            ),
                            validator: (val) {
                              if (val != newPassController.text)
                                return 'Passwords do not match';
                              return null;
                            },
                          ),
                          if (errorMsg != null) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: scheme.error.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: scheme.error.withOpacity(0.3)),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.error_outline_rounded,
                                      color: scheme.error, size: 16),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(errorMsg!,
                                        style: TextStyle(
                                            color: scheme.error,
                                            fontSize: 12)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Actions
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: loading
                                ? null
                                : () => Navigator.of(dialogContext).pop(),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: loading
                                ? null
                                : () async {
                                    if (!formKey.currentState!.validate())
                                      return;
                                    setDialogState(() {
                                      loading = true;
                                      errorMsg = null;
                                    });
                                    final error = await _authService
                                        .changePassword(
                                            newPassController.text);
                                    if (!dialogContext.mounted) return;
                                    if (error == null) {
                                      Navigator.of(dialogContext).pop();
                                      if (mounted) {
                                        _showSuccessSnackbar(
                                            'Password updated successfully');
                                      }
                                    } else {
                                      setDialogState(() {
                                        loading = false;
                                        errorMsg = error;
                                      });
                                    }
                                  },
                            child: loading
                                ? SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: Theme.of(ctx)
                                            .colorScheme
                                            .onPrimary),
                                  )
                                : const Text('Update'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Text(message,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w500)),
          ],
        ),
        backgroundColor: const Color(0xFF2E7D32),
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Get initials from email
    final email = user?.email ?? '';
    final initials = email.isNotEmpty ? email[0].toUpperCase() : '?';

    return Scaffold(
      body: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.primary.withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            right: -80,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.primary.withOpacity(0.04),
              ),
            ),
          ),

          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: Column(
                  children: [
                    // ── Top bar ────────────────────────────────────────────
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Profile',
                              style: textTheme.headlineMedium),
                          Row(
                            children: [
                              // Theme toggle
                              _buildThemeToggle(context, isDark, scheme),
                              const SizedBox(width: 8),
                              // Sign out icon
                              _buildIconBtn(
                                icon: Icons.logout_rounded,
                                onTap: _signOut,
                                scheme: scheme,
                                tooltip: 'Sign out',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: 24),

                            // ── Avatar card ────────────────────────────────
                            Center(
                              child: Column(
                                children: [
                                  Container(
                                    width: 88,
                                    height: 88,
                                    decoration: BoxDecoration(
                                      color: scheme.primary,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: scheme.primary
                                              .withOpacity(0.35),
                                          blurRadius: 24,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Text(
                                        initials,
                                        style: TextStyle(
                                          fontSize: 34,
                                          fontWeight: FontWeight.w700,
                                          color: scheme.onPrimary,
                                          fontFamily: 'Georgia',
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Text('My Account',
                                      style: textTheme.headlineLarge),
                                  const SizedBox(height: 4),
                                  Text('Manage your profile',
                                      style: textTheme.bodyMedium),
                                ],
                              ),
                            ),

                            const SizedBox(height: 32),

                            // ── Info card ──────────────────────────────────
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'ACCOUNT DETAILS',
                                      style: textTheme.labelSmall?.copyWith(
                                        letterSpacing: 1.4,
                                        color: scheme.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Divider(color: scheme.outline, height: 1),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: scheme.primary
                                                .withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Icon(
                                              Icons.mail_outline_rounded,
                                              color: scheme.primary,
                                              size: 18),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text('Email',
                                                  style: textTheme.labelSmall),
                                              const SizedBox(height: 2),
                                              Text(
                                                email.isNotEmpty
                                                    ? email
                                                    : 'Unknown',
                                                style: textTheme.titleMedium,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ── Actions card ───────────────────────────────
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'SECURITY',
                                      style: textTheme.labelSmall?.copyWith(
                                        letterSpacing: 1.4,
                                        color: scheme.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Divider(color: scheme.outline, height: 1),
                                    const SizedBox(height: 8),
                                    _ActionTile(
                                      icon: Icons.key_rounded,
                                      label: 'Change Password',
                                      subtitle: 'Update your login password',
                                      onTap: _showChangePasswordDialog,
                                      scheme: scheme,
                                      textTheme: textTheme,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 32),

                            // ── Sign out button ────────────────────────────
                            OutlinedButton.icon(
                              icon: const Icon(Icons.logout_rounded, size: 18),
                              label: const Text('Sign Out'),
                              onPressed: _signOut,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: scheme.error,
                                side: BorderSide(
                                    color: scheme.error.withOpacity(0.4),
                                    width: 1.5),
                                minimumSize: const Size.fromHeight(54),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14)),
                              ),
                            ),
                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeToggle(
      BuildContext context, bool isDark, ColorScheme scheme) {
    return GestureDetector(
      onTap: () => MyApp.of(context)?.toggleTheme(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 52,
        height: 30,
        decoration: BoxDecoration(
          color: isDark ? scheme.primary : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: scheme.outline, width: 1),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment:
              isDark ? Alignment.centerRight : Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.all(3),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isDark ? scheme.onPrimary : scheme.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isDark
                    ? Icons.dark_mode_rounded
                    : Icons.light_mode_rounded,
                size: 13,
                color: isDark ? scheme.primary : scheme.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconBtn({
    required IconData icon,
    required VoidCallback onTap,
    required ColorScheme scheme,
    String? tooltip,
  }) {
    return Tooltip(
      message: tooltip ?? '',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: scheme.outline, width: 1),
          ),
          child: Icon(icon, size: 18, color: scheme.onSurface),
        ),
      ),
    );
  }
}

// ── Action tile row ───────────────────────────────────────────────────────────
class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;
  final ColorScheme scheme;
  final TextTheme textTheme;

  const _ActionTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
    required this.scheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: scheme.primary, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  Text(subtitle, style: textTheme.bodyMedium),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: scheme.onSurface.withOpacity(0.3), size: 20),
          ],
        ),
      ),
    );
  }
}