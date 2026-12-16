import "package:flutter/material.dart";

class AnotherScreen extends StatelessWidget {
  final Widget bottomBar;

  const AnotherScreen({
    super.key,
    required this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
      ),

      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Profile Picture
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              backgroundImage: AssetImage(
                'assets/images/st.jpg',
              ),
            ),

            SizedBox(height: 30),

            Text(
              "Personal Information",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 25),

            // Name
            ListTile(
              leading: Icon(Icons.person, color: Colors.blue),
              title: Text("Name"),
              subtitle: Text("Shee Shu Ting"),
            ),

            // Matric Number
            ListTile(
              leading: Icon(Icons.school, color: Colors.blue),
              title: Text("Matric No"),
              subtitle: Text("228742"),
            ),

            // Hometown
            ListTile(
              leading: Icon(Icons.home, color: Colors.blue),
              title: Text("Hometown"),
              subtitle: Text("Seremban"),
            ),
          ],
        ),
      ),

      bottomNavigationBar: bottomBar,
    );
  }
}
