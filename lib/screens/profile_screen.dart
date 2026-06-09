import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.menu, color: AppColors.primary),
                        const SizedBox(width: 16),
                        Text('WordMine',
                          style: GoogleFonts.inter(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.02,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.account_balance_wallet_outlined, color: AppColors.primary),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Column(
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primaryContainer, width: 2),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text('DA',
                          style: GoogleFonts.inter(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('David Adebayo',
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('Member since March 2024'.toUpperCase(),
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                      color: AppColors.onSurfaceVariant.withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.secondaryContainer.withValues(alpha: 0.3)),
                    ),
                    child: Text('12 copies sponsored',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        color: AppColors.secondaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(child: _statTile(Icons.local_fire_department, AppColors.primary, 'STREAK', '14 days')),
                    const SizedBox(width: 12),
                    Expanded(child: _statTile(Icons.schedule_outlined, AppColors.primary, 'READING', '86 hrs')),
                    const SizedBox(width: 12),
                    Expanded(child: _statTile(Icons.star, AppColors.secondary, 'POINTS', '2,450')),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    children: [
                      _settingsItem(Icons.notifications_outlined, 'Notification preferences'),
                      const Divider(height: 1, color: Color(0x12FFFFFF)),
                      _settingsItem(Icons.format_size_outlined, 'Reading font size'),
                      const Divider(height: 1, color: Color(0x12FFFFFF)),
                      _settingsItem(Icons.translate_outlined, 'Bible translation'),
                      const Divider(height: 1, color: Color(0x12FFFFFF)),
                      _settingsItem(Icons.language_outlined, 'Language'),
                      const Divider(height: 1, color: Color(0x12FFFFFF)),
                      _settingsItem(Icons.info_outline, 'About WordMine'),
                      const Divider(height: 1, color: Color(0x12FFFFFF)),
                      _settingsItem(Icons.help_outline, 'Contact support'),
                      const Divider(height: 1, color: Color(0x12FFFFFF)),
                      _settingsItem(Icons.logout, 'Sign out', isDestructive: true),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Opacity(
                opacity: 0.4,
                child: Text('THE WORD ENDURES FOREVER'.toUpperCase(),
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statTile(IconData icon, Color iconColor, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(height: 4),
          Text(label,
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
              color: AppColors.onSurfaceVariant.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 4),
          Text(value,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: iconColor == AppColors.secondary ? AppColors.secondary : Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingsItem(IconData icon, String label, {bool isDestructive = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: isDestructive ? AppColors.error : AppColors.onSurfaceVariant,
                size: 20,
              ),
              const SizedBox(width: 16),
              Text(label,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDestructive ? AppColors.error : AppColors.onSurface,
                ),
              ),
            ],
          ),
          if (!isDestructive)
            Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant.withValues(alpha: 0.4), size: 20),
        ],
      ),
    );
  }
}
