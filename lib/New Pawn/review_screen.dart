import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../Home/home_screen.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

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

            // STEP INDICATOR — fixed, all 5 active gold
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
                  _buildStep(5, 'Review', true),
                ],
              ),
            ),

            // SCROLLABLE BODY
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ── WHITE BG SECTION ─────────────────────
                    Container(
                      width: double.infinity,
                      color: const Color(0xFFFFFFFF),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.044,
                        vertical: screenHeight * 0.022,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Title
                          const Text(
                            'Loan Summary',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF5009A7),
                            ),
                          ),

                          const Divider(
                            height: 20,
                            color: Color(0xFF000000),
                            thickness: 1,
                          ),

                          // Total Gold Weight
                          _buildSummaryRow('Total Gold Weight', '42.5 grams',
                              valueBold: true),
                          SizedBox(height: screenHeight * 0.014),

                          // Total Gold Value
                          _buildSummaryRow('Total Gold Value', '2,55,000',
                              valueBold: true),
                          SizedBox(height: screenHeight * 0.014),

                          // Total amount
                          _buildSummaryRow('Total amount', '1,90,000',
                              valueBold: true),

                          SizedBox(height: screenHeight * 0.022),

                        ],
                      ),
                    ),

                    // ── #EEEEEE BG SECTION — Monthly Interest to Total Payable ──
                    Container(
                      width: double.infinity,
                      color: const Color(0xFFEEEEEE),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.044,
                        vertical: screenHeight * 0.022,
                      ),
                      child: Column(
                        children: [

                          // Monthly Interest + Total Interest row
                          Row(
                            children: [

                              // Monthly Interest card
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.04,
                                    vertical: screenHeight * 0.016,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: const [
                                      Text('Monthly Interest',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF2E3D3A),
                                        )),
                                      SizedBox(height: 6),
                                      Text('1,900',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF000000),
                                        )),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(width: screenWidth * 0.033),

                              // Total Interest card
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.04,
                                    vertical: screenHeight * 0.016,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: const [
                                      Text('Total Interest',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xFF2E3D3A),
                                        )),
                                      SizedBox(height: 6),
                                      Text('11,400',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF000000),
                                        )),
                                    ],
                                  ),
                                ),
                              ),

                            ],
                          ),

                          SizedBox(height: screenHeight * 0.016),

                          // Total Payable Amount card
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.044,
                              vertical: screenHeight * 0.018,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('Total Payable Amount',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF000000),
                                  )),
                                SizedBox(height: 6),
                                Text('2,01,400',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFCB9F42),
                                  )),
                              ],
                            ),
                          ),

                        ],
                      ),
                    ),

                    // ── #EEEEEE BG SECTION — Customer Details ──
                    SizedBox(height: screenHeight * 0.012),

                    Container(
                      width: double.infinity,
                      color: const Color(0xFFEEEEEE),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.044,
                        vertical: screenHeight * 0.022,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text('Customer Details',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF000000),
                            )),

                          SizedBox(height: screenHeight * 0.014),

                          _buildDetailRow('Name'),
                          SizedBox(height: screenHeight * 0.010),
                          _buildDetailRow('Mobile'),
                          SizedBox(height: screenHeight * 0.010),
                          _buildDetailRow('City'),
                          SizedBox(height: screenHeight * 0.010),
                          _buildDetailRow('ID Proof'),

                        ],
                      ),
                    ),

                    // Space before Back button
                    SizedBox(height: screenHeight * 0.04),

                    // BACK BUTTON
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.044,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            // Navigate back to HomeScreen, clear all stack
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const HomeScreen(),
                              ),
                              (route) => false,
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
                            'Back',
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
                    ),

                    SizedBox(height: screenHeight * 0.04),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  // Summary row — label left, value right bold
  Widget _buildSummaryRow(String label, String value,
      {bool valueBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0x990F0A00),
          )),
        Text(value,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: valueBold ? FontWeight.w700 : FontWeight.w400,
            color: const Color(0xFF000000),
          )),
      ],
    );
  }

  // Detail label row — grey text
  Widget _buildDetailRow(String label) {
    return Text(label,
      style: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: Color(0xFF7A8F8B),
      ));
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