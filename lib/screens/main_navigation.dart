import 'package:flutter/material.dart';
import '../models/bin_model.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';
import 'monitoring_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  final VoidCallback onLogout;

  const MainNavigation({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
    required this.onLogout,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  String _userName = 'Cammelia Putri';
  String _selectedPlantId = 'daisy';

  final List<SmartBin> _bins = [
    SmartBin(id: 'Smart Bin 01', location: 'Taman Area Utara', percentage: 90, itemCount: 42),
    SmartBin(id: 'Smart Bin 02', location: 'Taman Area Tengah', percentage: 45, itemCount: 19),
    SmartBin(id: 'Smart Bin 03', location: 'Taman Area Selatan', percentage: 30, itemCount: 12),
  ];

  final List<AppNotification> _notifications = [
    AppNotification(
      id: 'n1',
      binId: 'Smart Bin 01',
      title: 'Kapasitas Penuh (90%)!',
      description: 'Smart Bin 01 di Taman Area Utara hampir penuh dan memerlukan pengangkutan segera.',
      time: 'Baru saja',
      type: 'danger',
    ),
    AppNotification(
      id: 'n2',
      binId: 'Smart Bin 02',
      title: 'Aktivitas Pembuangan Terdeteksi',
      description: 'Sensor mendeteksi penambahan sampah pada Smart Bin 02 (45%).',
      time: '15 menit lalu',
      type: 'warning',
    ),
    AppNotification(
      id: 'n3',
      binId: 'Smart Bin 03',
      title: 'Kondisi Optimal',
      description: 'Smart Bin 03 berada pada kapasitas aman 30%.',
      time: '1 jam lalu',
      type: 'success',
      isRead: true,
    ),
  ];

  void _simulateWaste() {
    setState(() {
      for (final bin in _bins) {
        if (bin.percentage < 100) {
          bin.percentage = (bin.percentage + 10).clamp(0, 100);
          bin.itemCount += 4;
        }
      }
    });
  }

  void _confirmPickup(String binId) {
    setState(() {
      final bin = _bins.firstWhere((b) => b.id == binId);
      bin.percentage = 0;
      bin.itemCount = 0;
      for (final n in _notifications) {
        if (n.binId == binId) n.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    final pages = [
      DashboardScreen(
        isDark: isDark,
        onToggleTheme: widget.onToggleTheme,
        userName: _userName,
        selectedPlantId: _selectedPlantId,
        bins: _bins,
        unreadNotifCount: unreadCount,
        onSimulateWaste: _simulateWaste,
        onEmptyBin: _confirmPickup,
        onTapNotifBell: () => setState(() => _selectedIndex = 2),
        onTapProfile: () => setState(() => _selectedIndex = 3),
      ),
      MonitoringScreen(isDark: isDark, bins: _bins),
      NotificationScreen(
        isDark: isDark,
        notifications: _notifications,
        bins: _bins,
        onConfirmPickup: _confirmPickup,
        onMarkAllRead: () {
          setState(() {
            for (final n in _notifications) {
              n.isRead = true;
            }
          });
        },
      ),
      ProfileScreen(
        isDark: isDark,
        onToggleTheme: widget.onToggleTheme,
        userName: _userName,
        userEmail: 'cammelia@smartbin.id',
        selectedPlantId: _selectedPlantId,
        onUpdateProfile: (newName, newPlant) {
          setState(() {
            if (newName.isNotEmpty) _userName = newName;
            _selectedPlantId = newPlant;
          });
        },
        onLogout: widget.onLogout,
      ),
    ];

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        indicatorColor: primary.withValues(alpha: 0.16),
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: primary),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded, color: primary),
            label: 'Statistik',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text('$unreadCount'),
              child: const Icon(Icons.notifications_outlined),
            ),
            selectedIcon: Icon(Icons.notifications_rounded, color: primary),
            label: 'Notifikasi',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded, color: primary),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
