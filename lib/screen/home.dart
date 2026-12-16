import "package:flutter/material.dart";
import 'package:random_project_name/block.dart';
import 'package:random_project_name/component/mood_selector.dart';

class Home extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget bottomBar;

  const Home({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.bottomBar,
  });

  // Potential tool call
  void doSomething(String name) {
    ('Hello $name');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            doSomething('Dawood');
          },
          icon: const Icon(Icons.admin_panel_settings),
        ),
        title: const Center(
          child: Text("My first App"),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: onToggleTheme,
          ),
        ],
      ),

      // Fixed: Added SingleChildScrollView
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 40),

              // Profile Image
              ClipOval(
                child: Image.asset(
                  'assets/images/st.jpg',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 30),

              // Student Name
              const Text(
                "Shee Shu Ting",
                style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  backgroundColor: Colors.blue,
                ),
              ),

              const SizedBox(height: 10),

              // Mood Selector
              const MoodSelector(),

              const SizedBox(height: 10),

              // Student Label
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 19,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school,
                      size: 18,
                      color: Colors.white,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Student",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Three Image Blocks
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Block(
                        "assets/images/stailvell.jpg",
                        "random image",
                        colours: Colors.green,
                      ),
                    ),
                    Expanded(
                      child: Block(
                        "assets/images/stailvell.jpg",
                        "random image",
                        colours: Colors.blue,
                      ),
                    ),
                    Expanded(
                      child: Block(
                        "assets/images/stailvell.jpg",
                        "random image",
                        colours: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // Bottom Navigation Bar stays fixed
      bottomNavigationBar: bottomBar,
    );
  }
}
