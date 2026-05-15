import 'package:flutter/material.dart';
import '../New Pawn/customer_basic_details_screen.dart';

class FrameScreen extends StatelessWidget {
  const FrameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth,
      padding: EdgeInsets.only(
        top: screenHeight * 0.02,
        left: screenWidth * 0.044,
        right: screenWidth * 0.044,
        bottom: screenHeight * 0.04,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          SizedBox(height: screenHeight * 0.022),

          // Icon + Text row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // Round icon bg
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    'assets/Choose.png',
                    width: 26,
                    height: 26,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              SizedBox(width: screenWidth * 0.033),

              // Description text
              // w:230, Inter 12px w300, color #000000
              SizedBox(
                width: screenWidth * 0.64,
                child: const Text(
                  'Choose an existing customer or add a new customer',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFF000000),
                    height: 1.17,
                    letterSpacing: 0.12,
                  ),
                ),
              ),

            ],
          ),

          SizedBox(height: screenHeight * 0.028),

          // New Pawn button
          // w:327, h:48, radius:8, border:1px, color:#CB9F42
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CustomerBasicDetailsScreen(),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(
                  color: Color(0xFFCB9F42),
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: Colors.white,
              ),
              child: const Text(
                'New  Pawn',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFCB9F42),
                  letterSpacing: 0.12,
                  height: 1.0,
                ),
              ),
            ),
          ),

          SizedBox(height: screenHeight * 0.012),

          // Existing Pawn button
          // w:327, h:48, radius:8, border:1px, color:#5009A7
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(
                  color: Color(0xFF5009A7),
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: Colors.white,
              ),
              child: const Text(
                'Existing Pawn',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5009A7),
                  letterSpacing: 0.12,
                  height: 1.0,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}