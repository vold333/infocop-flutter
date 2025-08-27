import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  // Button data: icon asset, label
  final List<Map<String, dynamic>> buttons = [
    {'icon': 'assets/images/circle_plate.png', 'label': 'PLATE'},
    {'icon': 'assets/images/plate_reader.png', 'label': 'PLATE SCAN'},
    {'icon': 'assets/images/circle_name.png', 'label': 'NAME'},
    {'icon': 'assets/images/circle_vin.png', 'label': 'VIN'},
    {'icon': 'assets/images/circle_dl.png', 'label': 'DL #'},
    {'icon': 'assets/images/circle_dl_scan.png', 'label': 'DL SCAN'},
    {'icon': 'assets/images/circle_history.png', 'label': 'HISTORY'},
    {'icon': 'assets/images/circle_status.png', 'label': 'STATUS'},
    {'icon': 'assets/images/circle_hazmat.png', 'label': 'HAZMAT'},
    {'icon': 'assets/images/circle_user_profile.png', 'label': 'User Profile'},
    {'icon': 'assets/images/circle_day.png', 'label': 'Day/Night'},
    {'icon': 'assets/images/reset-password.png', 'label': 'Reset'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bluebg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/startlogo.png',
                      width: 40,
                      height: 40,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'InfoCopMobile',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'v1.0.0 - 1', // You can make this dynamic
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.settings, color: Colors.white),
                      onPressed: () {
                        // TODO: Open settings
                      },
                    ),
                  ],
                ),
              ),
              // Main grid
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: buttons.length,
                  itemBuilder: (context, index) {
                    final btn = buttons[index];
                    return GestureDetector(
                      onTap: () {
                        // TODO: Handle button tap
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                btn['icon'],
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            btn['label'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}