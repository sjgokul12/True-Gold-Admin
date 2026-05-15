import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomerdetailsScreen extends StatelessWidget {
  const CustomerdetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double hPad         = screenWidth * 0.044;

    // Pawn history data
    final List<Map<String, dynamic>> pawns = [
      {
        'name': 'Necklace',
        'id': 'ID: P001',
        'amount': '₹45,000',
        'date': '01 Dec 2025',
        'active': true,
        'overdue': false,
      },
      {
        'name': 'Bangles',
        'id': 'ID: P002',
        'amount': '₹52,000',
        'date': '15 Oct 2025',
        'active': false,
        'overdue': true,
      },
      {
        'name': 'Bangles',
        'id': 'ID: P002',
        'amount': '₹52,000',
        'date': '15 Oct 2025',
        'active': false,
        'overdue': true,
      },
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFFFFFFF),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        body: SafeArea(
          child: Column(
            children: [

              // ── STATUS BAR ───────────────────────
              Container(
                width: double.infinity,
                height: screenHeight * 0.005,
                color: const Color(0xFFFFFFFF),
              ),

              // ── APP BAR ──────────────────────────
              Container(
                width: double.infinity,
                height: 56,
                color: const Color(0xFF5009A7),
                padding: EdgeInsets.symmetric(horizontal: hPad),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios,
                        color: Colors.white, size: 20),
                    ),
                    SizedBox(width: screenWidth * 0.033),
                    Text('Customers',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: screenWidth * 0.051,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      )),
                  ],
                ),
              ),

              // ── SCROLLABLE BODY ──────────────────
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // ── PROFILE SECTION — bg:#F2F2F2, h:141 ──
                      Container(
                        width: double.infinity,
                        color: const Color(0xFFF2F2F2),
                        padding: EdgeInsets.symmetric(
                          horizontal: hPad,
                          vertical: screenHeight * 0.022,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // Row: avatar + name/phone/id + call+msg same line
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                // Priya.png avatar
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(screenWidth * 0.1),
                                  child: Image.asset('assets/Priya.png',
                                    width: screenWidth * 0.18,
                                    height: screenWidth * 0.18,
                                    fit: BoxFit.cover),
                                ),

                                SizedBox(width: screenWidth * 0.033),

                                // Name + phone + ID + badges
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      // Name + call + message same row
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('Priya Sharma',
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontSize: screenWidth * 0.046,
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF000000),
                                            )),
                                          // Call + Message icons — same line
                                          Row(
                                            children: [
                                              // call.png — #D9D9D9 circle
                                              Container(
                                                width: 40,
                                                height: 40,
                                                decoration: const BoxDecoration(
                                                  color: Color(0xFFD9D9D9),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Center(
                                                  child: Image.asset('assets/Call.png',
                                                    width: screenWidth * 0.075,
                                                    height: screenWidth * 0.075,
                                                    fit: BoxFit.contain),
                                                ),
                                              ),
                                              SizedBox(width: screenWidth * 0.025),
                                              // Message.png — #D9D9D9 circle
                                              Container(
                                                width: 40,
                                                height: 40,
                                                decoration: const BoxDecoration(
                                                  color: Color(0xFFD9D9D9),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Center(
                                                  child: Image.asset('assets/Message.png',
                                                    width: screenWidth * 0.075,
                                                    height: screenWidth * 0.075,
                                                    fit: BoxFit.contain),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: screenHeight * 0.004),

                                      // Phone — #00000099
                                      Text('+91 98765 43210',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: screenWidth * 0.033,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0x99000000),
                                        )),

                                      SizedBox(height: screenHeight * 0.004),

                                      // # C001 — semi bold 12px #00000099
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('# C001',
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0x99000000),
                                            )),
                                          // Badges
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  _buildBadge('1 Active',
                                                    const Color(0xFF8EFF95),
                                                    const Color(0xFF006935),
                                                    screenWidth),
                                                  SizedBox(height: screenHeight * 0.004),
                                                  // Frame8.png under 1 Active
                                                  Image.asset('assets/Frame8.png',
                                                    width: screenWidth * 0.040,
                                                    height: screenWidth * 0.020,
                                                    fit: BoxFit.contain),
                                                ],
                                              ),
                                              SizedBox(width: screenWidth * 0.015),
                                              _buildBadge('1 overdue',
                                                const Color(0xFFFEC5C5),
                                                const Color(0xFF690000),
                                                screenWidth),
                                            ],
                                          ),
                                        ],
                                      ),

                                    ],
                                  ),
                                ),

                              ],
                            ),

                            SizedBox(height: screenHeight * 0.012),

                            // Location row
                            Row(
                              children: [
                                Image.asset('assets/Location.png',
                                  width: screenWidth * 0.072,
                                  height: screenWidth * 0.072,
                                  fit: BoxFit.contain),
                                SizedBox(width: screenWidth * 0.020),
                                Text('12, MG Road, Bangalore',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: screenWidth * 0.033,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xFF000000),
                                  )),
                              ],
                            ),

                          ],
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.015),

                      // ── STATS ROW — w:328, h:56, radius:4 ──
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: Row(
                          children: [

                            // Total Loans — w:106, h:56, #F2F2F2
                            Expanded(
                              child: _buildStatCard('2', 'Total Loans',
                                const Color(0xFFCB9F42), screenWidth, screenHeight),
                            ),
                            const SizedBox(width: 4),

                            // Active Loans
                            Expanded(
                              child: _buildStatCard('1', 'Active Loans',
                                const Color(0xFFCB9F42), screenWidth, screenHeight),
                            ),
                            const SizedBox(width: 4),

                            // Total Amount
                            Expanded(
                              child: _buildStatCard('97,000', 'Total Amount',
                                const Color(0xFFCB9F42), screenWidth, screenHeight),
                            ),

                          ],
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.020),

                      // ── ADD NEW PAWN BUTTON ──────────────
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: SizedBox(
                          width: double.infinity,
                          height: screenHeight * 0.062,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5009A7),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                              elevation: 0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset('assets/Add.png',
                                  width: screenWidth * 0.036,
                                  height: screenWidth * 0.036,
                                  fit: BoxFit.contain,
                                  color: Colors.white),
                                SizedBox(width: screenWidth * 0.025),
                                Text('Add New Pawn',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: screenWidth * 0.038,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  )),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.022),

                      // ── PAWN HISTORY ─────────────────────
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Pawn History (2)',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: screenWidth * 0.041,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF000000),
                              )),
                            Text('View all',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF000000),
                                letterSpacing: 0.01 * 12,
                              )),
                          ],
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.012),

                      // Pawn cards — w:329, h:104, bg:#F2F2F2
                      // gap between cards white color
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: Column(
                          children: List.generate(pawns.length, (i) {
                            final p = pawns[i];
                            return Column(
                              children: [
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF2F2F2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.044,
                                    vertical: screenHeight * 0.014,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      // Name + badge row
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              // Necklace name — bold
                                              Text(p['name'],
                                                style: TextStyle(
                                                  fontFamily: 'Inter',
                                                  fontSize: screenWidth * 0.036,
                                                  fontWeight: FontWeight.w600,
                                                  color: const Color(0xFF000000),
                                                  letterSpacing: 0.01 * screenWidth * 0.036,
                                                )),
                                              SizedBox(height: screenHeight * 0.004),
                                              // ID
                                              Text(p['id'],
                                                style: TextStyle(
                                                  fontFamily: 'Inter',
                                                  fontSize: screenWidth * 0.028,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color(0xFF7A8F8B),
                                                )),
                                            ],
                                          ),
                                          // Badge only
                                          Row(
                                            children: [
                                              if (p['active'])
                                                _buildBadge('1 Active',
                                                  const Color(0xFF8EFF95),
                                                  const Color(0xFF006935),
                                                  screenWidth)
                                              else if (p['overdue'])
                                                _buildBadge('1 overdue',
                                                  const Color(0xFFFEC5C5),
                                                  const Color(0xFF690000),
                                                  screenWidth),
                                            ],
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: screenHeight * 0.010),

                                      // Loan Amount + Pawn Date + arrow
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [

                                          // Loan Amount
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text('Loan Amount',
                                                style: TextStyle(
                                                  fontFamily: 'Inter',
                                                  fontSize: screenWidth * 0.028,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color(0xFF7A8F8B),
                                                )),
                                              SizedBox(height: screenHeight * 0.004),
                                              Text(p['amount'],
                                                style: TextStyle(
                                                  fontFamily: 'Inter',
                                                  fontSize: screenWidth * 0.038,
                                                  fontWeight: FontWeight.w700,
                                                  color: const Color(0xFF000000),
                                                )),
                                            ],
                                          ),

                                          // Pawn Date
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text('Pawn Date',
                                                style: TextStyle(
                                                  fontFamily: 'Inter',
                                                  fontSize: screenWidth * 0.028,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color(0xFF7A8F8B),
                                                )),
                                              SizedBox(height: screenHeight * 0.004),
                                              Text(p['date'],
                                                style: TextStyle(
                                                  fontFamily: 'Inter',
                                                  fontSize: screenWidth * 0.038,
                                                  fontWeight: FontWeight.w700,
                                                  color: const Color(0xFF000000),
                                                )),
                                            ],
                                          ),

                                          // Frame8.png — replaces arrow
                                          Image.asset('assets/Frame8.png',
                                            width: screenWidth * 0.075,
                                            height: screenWidth * 0.075,
                                            fit: BoxFit.contain),

                                        ],
                                      ),

                                    ],
                                  ),
                                ),
                                // White gap between cards
                                if (i < pawns.length - 1)
                                  SizedBox(height: screenHeight * 0.018),
                              ],
                            );
                          }),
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
      ),
    );
  }

  // Stat card widget
  Widget _buildStatCard(String value, String label, Color valueColor,
      double screenWidth, double screenHeight) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(value,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: screenWidth * 0.046,
              fontWeight: FontWeight.w700,
              color: valueColor,
            )),
          SizedBox(height: screenHeight * 0.004),
          Text(label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0x99000000),
            )),
        ],
      ),
    );
  }

  // Badge widget
  Widget _buildBadge(String text, Color bg, Color textColor, double screenWidth) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.025,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: screenWidth * 0.028,
          fontWeight: FontWeight.w500,
          color: textColor,
        )),
    );
  }
}