import "package:flutter/material.dart";
import 'package:random_project_name/screen/another_screen.dart';
import 'package:random_project_name/screen/home.dart';

void main() {
  runApp(const MainPage());
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  ThemeMode _themeMode = ThemeMode.light;

  int _currentPage = 0;
  // this is state is the "logic" of dark and light mode
  void _toggleTheme() {
    setState(() {
      // _themeMode = _themeMode == ThemeMode.light
      //     ? ThemeMode.dark
      //     : ThemeMode.light;

      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  // View the current index of BottomNavigationBar
  void _onTappedIcon(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentPage,
      onTap: _onTappedIcon,
      // List ~ Array
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(
          icon: Icon(Icons.airline_seat_legroom_extra_sharp),
          label: "Another Page",
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: _currentPage == 0
          ? Home(
              isDarkMode: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
              bottomBar: _buildBottomNavigationBar(),
            )
          : AnotherScreen(
              bottomBar: _buildBottomNavigationBar(),
            ), // put the dark/light mode theme parameter here !
    );
  }
}
