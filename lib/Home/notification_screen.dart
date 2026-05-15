import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFFFFFFF),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: Column(
          children: [

            // STATUS BAR
            Container(
              width: double.infinity,
              height: screenHeight * 0.038,
              color: const Color(0xFFFFFFFF),
            ),

            // APP BAR
            Container(
              width: double.infinity,
              height: screenHeight * 0.072,
              color: const Color(0xFF5009A7),
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.044),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios,
                        color: Colors.white, size: 20),
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  const Text(
                    'Notification',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // BODY
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Today + Mark all as read — white bg
                    Container(
                      color: const Color(0xFFFFFFFF),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.044,
                        vertical: screenHeight * 0.016,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Today',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF7A8F8B),
                            )),
                          Text('Mark all as read',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF0088FF),
                            )),
                        ],
                      ),
                    ),

                    // CARD 1 — Priya Sharma — bg: #F4F7F6
                    // bg continues from here to card 2 end
                    Container(
                      color: const Color(0xFFF4F7F6),
                      child: Column(
                        children: [

                          // Card 1 — Priya Sharma
                          _buildCard(
                            screenWidth: screenWidth,
                            screenHeight: screenHeight,
                            cardImage: 'assets/over.png',
                            badgeText: 'Due Tomorrow',
                            badgeColor: const Color(0xFFFA5757),
                            date: '03 Mar 2026',
                            message: 'Pawn P001 for Priya Sharma is due tomorrow.',
                            personImage: 'assets/Ellipse.png',
                            personName: 'Priya Sharma',
                          ),

                          Divider(height: 1,
                            color: const Color(0xFFE0E0E0),
                            indent: screenWidth * 0.044,
                            endIndent: screenWidth * 0.044),

                          // Card 2 — Ramesh Kumar
                          _buildCard(
                            screenWidth: screenWidth,
                            screenHeight: screenHeight,
                            cardImage: 'assets/creditcard.png',
                            badgeText: 'Payment Received',
                            badgeColor: const Color(0xFF57FA6A),
                            date: '03 Mar 2026',
                            message: 'Payment of ₹29,260 received from Ramesh Kumar.',
                            personImage: 'assets/Ellipse1.png',
                            personName: 'Ramesh Kumar',
                          ),

                        ],
                      ),
                    ),

                    // CARD 3 — Ramesh Kumar — bg: #FFFFFF
                    Container(
                      color: const Color(0xFFFFFFFF),
                      child: _buildCard(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        cardImage: 'assets/creditcard.png',
                        badgeText: 'Payment Received',
                        badgeColor: const Color(0xFF57FA6A),
                        date: '03 Mar 2026',
                        message: 'Payment of ₹29,260 received from Ramesh Kumar.',
                        personImage: 'assets/Ellipse1.png',
                        personName: 'Ramesh Kumar',
                      ),
                    ),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required double screenWidth,
    required double screenHeight,
    required String cardImage,
    required String badgeText,
    required Color badgeColor,
    required String date,
    required String message,
    required String personImage,
    required String personName,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.044,
        vertical: screenHeight * 0.016,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Left — round image
          Container(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
              color: Color(0xFFFFFFFF),
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Image.asset(cardImage, fit: BoxFit.contain),
              ),
            ),
          ),

          SizedBox(width: screenWidth * 0.033),

          // Right content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Badge + Date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        badgeText,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF000000), // black font
                        ),
                      ),
                    ),
                    Text(date,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF7A8F8B),
                      )),
                  ],
                ),

                SizedBox(height: screenHeight * 0.008),

                // Message
                Text(message,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF7A8F8B),
                    height: 1.4,
                  )),

                SizedBox(height: screenHeight * 0.008),

                // Person row
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(personImage,
                        width: 24, height: 24, fit: BoxFit.cover),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Text(personName,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2E3D3A),
                      )),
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