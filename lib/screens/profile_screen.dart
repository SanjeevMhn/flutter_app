import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.amber,
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              width: 200,
              height: 200,
              margin: EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(200),
                color: Colors.blue,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("John Doe", style: TextStyle(fontSize: 28)),
                SizedBox(height: 5),
                const Text("john@gmail.com", style: TextStyle(fontSize: 18)),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Card(
                      color: Colors.blue[300],
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 12,
                          ),
                          child: Column(
                            children: [
                              const Text(
                                "120",
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.white,
                                ),
                              ),
                              const Text(
                                "posts",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Card(
                      color: Colors.blue[300],
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 12,
                          ),
                          child: Column(
                            children: [
                              const Text(
                                "25,000",
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.white,
                                ),
                              ),
                              const Text(
                                "followers",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Column(
                  children: [
                    Center(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text(
                          "Edit Profile",
                          style: TextStyle(fontSize: 22),
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text(
                          "Settings",
                          style: TextStyle(fontSize: 22),
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text(
                          "Logout",
                          style: TextStyle(fontSize: 22),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
