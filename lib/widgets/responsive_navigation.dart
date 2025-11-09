import 'package:flutter/material.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';

class ResponsiveNavigation extends StatelessWidget {
  final Widget child;
  final int currentIndex;
  final Function(int) onNavigate;

  const ResponsiveNavigation({
    super.key,
    required this.child,
    required this.currentIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    if (isMobile) {
      return Scaffold(
        body: child,
        bottomNavigationBar: _buildBottomNavBar(context),
      );
    } else if (isTablet) {
      return Scaffold(
        body: Row(
          children: [
            _buildSideNav(context, collapsed: true),
            Expanded(child: child),
          ],
        ),
      );
    } else {
      return Scaffold(
        body: Row(
          children: [
            _buildSideNav(context, collapsed: false),
            Expanded(child: child),
          ],
        ),
      );
    }
  }

  Widget _buildBottomNavBar(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onNavigate,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: ThemeHelper.primaryColor,
      unselectedItemColor: ThemeHelper.textColor.withOpacity(0.6),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'About',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.work),
          label: 'Projects',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.business_center),
          label: 'Experience',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.contact_mail),
          label: 'Contact',
        ),
      ],
    );
  }

  Widget _buildSideNav(BuildContext context, {required bool collapsed}) {
    return Container(
      width: collapsed ? 80 : 200,
      decoration: BoxDecoration(
        color: ThemeHelper.backgroundColor,
        border: Border(
          right: BorderSide(
            color: ThemeHelper.primaryColor.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          if (!collapsed)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Vikas P',
                style: ThemeHelper.getHeadingStyle(fontSize: 20),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ThemeHelper.primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.code, color: Colors.white),
            ),
          const SizedBox(height: 20),
          _buildNavItem(context, 0, Icons.home, 'Home', collapsed),
          _buildNavItem(context, 1, Icons.person, 'About', collapsed),
          _buildNavItem(context, 2, Icons.work, 'Projects', collapsed),
          _buildNavItem(context, 3, Icons.business_center, 'Experience', collapsed),
          _buildNavItem(context, 4, Icons.contact_mail, 'Contact', collapsed),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
    bool collapsed,
  ) {
    final isSelected = currentIndex == index;
    return InkWell(
      onTap: () => onNavigate(index),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? ThemeHelper.primaryColor.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(
                  color: ThemeHelper.primaryColor.withOpacity(0.3),
                  width: 1,
                )
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? ThemeHelper.primaryColor
                  : ThemeHelper.textColor.withOpacity(0.7),
            ),
            if (!collapsed) ...[
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? ThemeHelper.primaryColor
                      : ThemeHelper.textColor.withOpacity(0.7),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

