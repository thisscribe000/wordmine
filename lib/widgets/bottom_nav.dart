import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0x0DFFFFFF))),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
        selectedItemColor: AppColors.primaryContainer,
        unselectedItemColor: AppColors.onTertiaryFixedVariant,
        selectedLabelStyle: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined, color: currentIndex == 0 ? AppColors.primaryContainer : AppColors.onTertiaryFixedVariant),
            activeIcon: Icon(Icons.menu_book_outlined, color: AppColors.primaryContainer),
            label: 'Read',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined, color: currentIndex == 1 ? AppColors.primaryContainer : AppColors.onTertiaryFixedVariant),
            activeIcon: Icon(Icons.calendar_today_outlined, color: AppColors.primaryContainer),
            label: 'Plans',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_outline, color: currentIndex == 2 ? AppColors.primaryContainer : AppColors.onTertiaryFixedVariant),
            activeIcon: Icon(Icons.star, color: AppColors.primaryContainer),
            label: 'Points',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.handshake_outlined, color: currentIndex == 3 ? AppColors.primaryContainer : AppColors.onTertiaryFixedVariant),
            activeIcon: Icon(Icons.handshake_outlined, color: AppColors.primaryContainer),
            label: 'Give',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, color: currentIndex == 4 ? AppColors.primaryContainer : AppColors.onTertiaryFixedVariant),
            activeIcon: Icon(Icons.person, color: AppColors.primaryContainer),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
