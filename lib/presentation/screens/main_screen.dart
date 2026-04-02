import 'package:flutter/material.dart';
import 'package:wallet/presentation/screens/dashboard_screen.dart';
import 'package:wallet/presentation/screens/history_screen.dart';
import 'package:wallet/presentation/screens/input_screen.dart';
import 'package:wallet/presentation/screens/reports_screen.dart';
import 'package:wallet/presentation/screens/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose(); 
    super.dispose();
  }

  final List<Widget> _pages = const [
    DashboardScreen(),
    HistoryScreen(),
    ReportsScreen(),
    SettingsScreen(),
  ];

  
  void _onTabTapped(int index) {
    
    _pageController.jumpToPage(index);

    
    setState(() {
      _currentIndex = index;
    });
  }

  
  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onAddTransaction() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const InputScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: _pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _onAddTransaction,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

// class MainScreen extends StatefulWidget {
//   const MainScreen({super.key});

//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int _currentIndex = 0;

//   final List<Widget> _pages = const [
//     DashboardScreen(),
//     HistoryScreen(),
//     ReportsScreen(),
//     SettingsScreen(),
//   ];

//   void _onTabTapped(int index) {
//     setState(() {
//       _currentIndex = index;
//     });
//   }

//   void _onAddTransaction() {
//        Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const InputScreen()),
//           );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // 🔥 Main content
//       body: IndexedStack(
//         index: _currentIndex,
//         children: _pages,
//       ),

//       // 🔥 Bottom Navigation
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: _onTabTapped,
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.dashboard),
//             label: 'Dashboard',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.receipt_long),
//             label: 'History',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.bar_chart),
//             label: 'Reports',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: 'Settings',
//           ),
//         ],
//       ),

//       // 🔥 FAB (Add Transaction)
//       floatingActionButton: FloatingActionButton(
//         onPressed: _onAddTransaction,
//         child: const Icon(Icons.add),
//       ),

//       // Optional: center FAB
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//     );
//   }
// }
