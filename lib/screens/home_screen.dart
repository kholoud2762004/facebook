import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'facebook',
                        style: TextStyle(
                          color: Color(0xFF1877F2),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.black,
                      child: Icon(Icons.add, color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      child: const Icon(Icons.search, color: Colors.black, size: 18),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/images/Messenger.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Icon(Icons.home, color: Color(0xFF1877F2), size: 28),
                  const Icon(Icons.ondemand_video, color: Colors.grey, size: 28),
                  const Icon(Icons.store, color: Colors.grey, size: 28),
                  const Icon(Icons.group, color: Colors.grey, size: 28),
                  const Icon(Icons.notifications, color: Colors.grey, size: 28),
                  const CircleAvatar(
                    radius: 14,
                    backgroundImage: AssetImage('assets/images/group7.png.png'),
                  ),
                ],
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundImage: AssetImage('assets/images/group7.png.png'),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        "What's in your mind?",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                    const Icon(Icons.photo, color: Colors.green),
                  ],
                ),
              ),
              const Divider(thickness: 6, color: Color(0xFFF0F2F5)),
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(8),
                  children: [
                    Container(
                      width: 110,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/group7.png.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      width: 110,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/group19.png.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 6,
                            left: 6,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Color(0xFF1877F2),
                                shape: BoxShape.circle,
                              ),
                              child: const CircleAvatar(
                                radius: 14,
                                backgroundImage: AssetImage('assets/images/group19.png.png'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/rectangle10.png.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 6,
                            left: 6,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Color(0xFF1877F2),
                                shape: BoxShape.circle,
                              ),
                              child: const CircleAvatar(
                                radius: 14,
                                backgroundImage: AssetImage('assets/images/rectangle10.png.png'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(thickness: 6, color: Color(0xFFF0F2F5)),
              Image.asset(
                'assets/images/route.png',
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              const Divider(thickness: 6, color: Color(0xFFF0F2F5)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}