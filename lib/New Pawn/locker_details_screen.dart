import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'review_screen.dart';

class LockerDetailsScreen extends StatefulWidget {
  const LockerDetailsScreen({super.key});

  @override
  State<LockerDetailsScreen> createState() => _LockerDetailsScreenState();
}

class _LockerDetailsScreenState extends State<LockerDetailsScreen> {
  final TextEditingController _lockerController = TextEditingController();
  final TextEditingController _sealController   = TextEditingController();

  @override
  void dispose() {
    _lockerController.dispose();
    _sealController.dispose();
    super.dispose();
  }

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
              height: 56,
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
                    'New Pawn',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),

            // STEP INDICATOR — fixed
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.018,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStep(1, 'Customer\nDetails', true),
                  _buildLine(),
                  _buildStep(2, 'Gold\nDetails', true),
                  _buildLine(),
                  _buildStep(3, 'Loan\nDetails', true),
                  _buildLine(),
                  _buildStep(4, 'Locker\nDetails', true),
                  _buildLine(),
                  _buildStep(5, 'Review\nDetails', false),
                ],
              ),
            ),

            

            // SCROLLABLE BODY
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.044,
                  vertical: screenHeight * 0.022,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Title
                    const Text(
                      'Gold Storage Information',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5009A7),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.022),

                    // Outer grey rectangle — bg:#F5F5F5, radius:8
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.044,
                        vertical: screenHeight * 0.022,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Locker number label
                          const Text(
                            'Locker number',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E3D3A),
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.010),

                          // Locker input — w:296, h:44, radius:6, bg:#FFFFFF, border:#00000033
                          SizedBox(
                            width: double.infinity,
                            height: 44,
                            child: TextField(
                              controller: _lockerController,
                              decoration: InputDecoration(
                                hintText: 'Enter lock number',
                                hintStyle: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFFB9B9B9),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(
                                      color: Color(0x4D000000), width: 1),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(
                                      color: Color(0x4D000000), width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(
                                      color: Color(0xFF5009A7), width: 1.5),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                counterText: '',
                              ),
                              style: const TextStyle(
                                  fontFamily: 'Inter', fontSize: 13),
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.018),

                          // Packet / Seal label
                          const Text(
                            'Packet  /  Seal number',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E3D3A),
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.010),

                          // Seal input — same style
                          SizedBox(
                            width: double.infinity,
                            height: 44,
                            child: TextField(
                              controller: _sealController,
                              decoration: InputDecoration(
                                hintText: 'Enter lock number',
                                hintStyle: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFFB9B9B9),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(
                                      color: Color(0x4D000000), width: 1),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(
                                      color: Color(0x4D000000), width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(
                                      color: Color(0xFF5009A7), width: 1.5),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                counterText: '',
                              ),
                              style: const TextStyle(
                                  fontFamily: 'Inter', fontSize: 13),
                            ),
                          ),

                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.03),

                    // Note box — border radius:8, border:#00000033
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0x4D000000),
                          width: 1,
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.044,
                        vertical: screenHeight * 0.016,
                      ),
                      child: RichText(
                        text: const TextSpan(
                          children: [
                            // "Note :" — bold
                            TextSpan(
                              text: 'Note : ',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF000000),
                                height: 1.4,
                              ),
                            ),
                            // rest — regular
                            TextSpan(
                              text:
                                  'The QR code and barcode will be used to track and retrieve the pledged gold. Please print and attach these codes to the storage packet.',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF000000),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Space before Continue — same as other screens
                    SizedBox(height: screenHeight * 0.14),

                    // Continue
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ReviewScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5009A7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: 0.12,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.02),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildStep(int step, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFFCB9F42)
                : const Color(0xFF364153),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$step',
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: isActive
                ? const Color(0xFFCB9F42)
                : const Color(0xFF000000),
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildLine() {
    return Expanded(
      child: Container(
        height: 1.5,
        color: const Color(0xFF5009A7),
        margin: const EdgeInsets.only(bottom: 28),
      ),
    );
  }
}