import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../loads/presentation/create_load_screen.dart';
import '../../loads/presentation/loads_screen.dart';
import '../../messages/presentation/messages_screen.dart';
import '../../notifications/presentation/notifications_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../trips/presentation/my_trips_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.userName,
    required this.role,
    super.key,
  });

  final String userName;
  final String role;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  bool get _isDriver =>
      widget.role == 'driver' || widget.role == 'Водитель';

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final isDriver = _isDriver;

    final pages = <Widget>[
      isDriver ? const LoadsScreen() : const CreateLoadScreen(),
      MyTripsScreen(isDriver: isDriver),
      const MessagesScreen(),
      _MoreScreen(
        userName: widget.userName,
        isDriver: isDriver,
      ),
    ];

    final labels = [
      strings.loads,
      isDriver ? strings.myTrips : strings.myLoads,
      strings.messages,
      strings.more,
    ];

    return Scaffold(
      // Убираем AppBar главной страницы: у вложенных экранов
      // (поиск грузов, сообщения, мои грузы) уже есть собственные заголовки.
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0066FF),
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.local_shipping_outlined),
            activeIcon: const Icon(Icons.local_shipping),
            label: labels[0],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.assignment_outlined),
            activeIcon: const Icon(Icons.assignment),
            label: labels[1],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.chat_bubble_outline),
            activeIcon: const Icon(Icons.chat_bubble),
            label: labels[2],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.more_horiz),
            activeIcon: const Icon(Icons.more_horiz),
            label: labels[3],
          ),
        ],
      ),
    );
  }
}

class _MoreScreen extends StatelessWidget {
  const _MoreScreen({
    required this.userName,
    required this.isDriver,
  });

  final String userName;
  final bool isDriver;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.more),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person_outline),
              ),
              title: Text(userName),
              subtitle: Text(isDriver ? strings.driver : strings.shipper),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(strings.profile),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ProfileScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications_outlined),
            title: Text(strings.notifications),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}