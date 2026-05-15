import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SlideMenuScreen extends StatelessWidget {
  const SlideMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // MediaQuery
    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    final List<Map<String, dynamic>> menuItems = [
      {'icon': 'assets/overdue1.png',  'label': 'Overdue'},
      {'icon': 'assets/rental.png',   'label': 'Rental'},
      {'icon': 'assets/Frame4.png',   'label': 'Customers'},
      {'icon': 'assets/Frame4.png',   'label': 'Notification'},
      {'icon': 'assets/Frame4.png',   'label': 'Settings'},
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: SafeArea(
          child: Column(
            children: [

              // TOP — X icon + Shop Name + Date
              Padding(
                padding: EdgeInsets.only(
                  top: screenHeight * 0.022,
                  left: screenWidth * 0.044,
                  right: screenWidth * 0.044,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    // X button — close
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset(
                        'assets/x.png',
                        width: 32,
                        height: 32,
                        fit: BoxFit.contain,
                      ),
                    ),

                    SizedBox(width: screenWidth * 0.055),

                    // Shop Name + Date
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Lakshmi Gold & Jewels
                        SizedBox(
                          width: screenWidth * 0.63,
                          child: const Text(
                            'Lakshmi Gold & Jewels',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFCB9F42),
                              height: 1.0,
                              letterSpacing: 0,
                            ),
                          ),
                        ),

                        // Reduced space between name and date
                        SizedBox(height: screenHeight * 0.006),

                        // Today: 04 Mar 2026
                        const Text(
                          'Today: 04 Mar 2026',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color(0x99020202),
                            height: 1.0,
                            letterSpacing: 0,
                          ),
                        ),

                      ],
                    ),

                  ],
                ),
              ),

              // Space before divider — 2 steps down from Today date
              SizedBox(height: screenHeight * 0.045),

              // Divider
              const Divider(
                color: Color(0xFFE0E0E0),
                thickness: 1,
                height: 1,
              ),

              SizedBox(height: screenHeight * 0.015),

              // MENU ITEMS
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.044,
                  ),
                  itemCount: menuItems.length,
                  separatorBuilder: (_, _) => SizedBox(height: screenHeight * 0.008),
                  itemBuilder: (context, index) {
                    final item = menuItems[index];
                    return _buildMenuItem(
                      context: context,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      imagePath: item['icon'],
                      label: item['label'],
                    );
                  },
                ),
              ),

              // LOGOUT BUTTON
              Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.044,
                  right: screenWidth * 0.044,
                  bottom: screenHeight * 0.045,
                  top: screenHeight * 0.02,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: screenHeight * 0.062,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5009A7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/logout.png',
                          width: 20,
                          height: 20,
                          fit: BoxFit.contain,
                          color: Colors.white,
                        ),
                        SizedBox(width: screenWidth * 0.03),
                        const Text(
                          'Logout',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: 0.12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  // Menu Item Row
  // width: 328, height: 40, radius: 4, bg: #F6F2F2
  Widget _buildMenuItem({
    required BuildContext context,
    required double screenWidth,
    required double screenHeight,
    required String imagePath,
    required String label,
  }) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFF6F2F2),
          borderRadius: BorderRadius.circular(4),
        ),
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.044),
        child: Row(
          children: [

            // Left icon
            Image.asset(
              imagePath,
              width: 24,
              height: 24,
              fit: BoxFit.contain,
              color: const Color(0xFF5009A7),
            ),

            SizedBox(width: screenWidth * 0.044),

            // Label — Inter 12px w400
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF000000),
                  height: 1.0,
                  letterSpacing: 0,
                ),
              ),
            ),

            // Right arrow — Frame5.png
            Image.asset(
              'assets/Frame5.png',
              width: 18,
              height: 18,
              fit: BoxFit.contain,
              color: const Color(0xFF5009A7),
            ),

          ],
        ),
      ),
    );
  }
}