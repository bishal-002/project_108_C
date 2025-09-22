import 'package:flutter/material.dart';
import 'package:project/pages/daily_tasks_page.dart';
import 'package:project/pages/weekly_tasks_pages.dart';
import 'package:project/pages/important_tasks_page.dart';
import 'package:project/auth/auth_service.dart';
import 'welcome.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final AuthService authService = AuthService();

  final List<Widget> _pages = [
    DailyTasksPage(),
    WeeklyTasksPage(),
    ImportantTasksPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _logout() async {
    await authService.signOut();
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => WelcomePage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To-Do List"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.today),
            label: "Daily",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_view_week),
            label: "Weekly",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: "Important",
          ),
        ],
      ),
    );
  }
}
