import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'slidemenu_screen.dart';
import 'notification_screen.dart';
import 'frame_screen.dart';
import '../Customers/customer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {

  final TextEditingController _searchController = TextEditingController();
  late ScrollController _tickerController;
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _tickerController = ScrollController();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _animController.addListener(() {
      if (_tickerController.hasClients &&
          _tickerController.position.maxScrollExtent > 0) {
        _tickerController.jumpTo(
          _animController.value * _tickerController.position.maxScrollExtent,
        );
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tickerController.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    // ── Responsive values ──────────────────────────
    final double statusBarH     = screenHeight * 0.038; // ~28px on 720p
    final double appBarH        = screenHeight * 0.22;  // ~158px on 720p
    final double tickerH        = screenHeight * 0.052; // ~37px on 720p
    final double iconSize       = screenWidth  * 0.062; // ~24px on 390w
    final double hPad           = screenWidth  * 0.044; // ~17px
    final double searchH        = screenHeight * 0.062; // ~45px
    final double infoCardH      = screenHeight * 0.078; // ~56px
    final double loanCardH      = screenHeight * 0.075; // ~54px
    final double actionBoxSize  = screenWidth  * 0.178; // ~70px on 390w
    final double btnH           = screenHeight * 0.062; // ~45px
    // ───────────────────────────────────────────────

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFFFFFFF),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),

        // ════════════════════════════════════════
        // BOTTOM NAV — SafeArea + responsive height
        // ════════════════════════════════════════
        bottomNavigationBar: SafeArea(
          child: Container(
            width: double.infinity,
            height: 56,
            color: const Color(0xFF5009A7),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // Vector.png — home, active underline
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/Vector.png',
                      width: iconSize, height: iconSize,
                      fit: BoxFit.contain),
                    SizedBox(height: screenHeight * 0.004),
                    Container(
                      width: screenWidth * 0.05,
                      height: screenHeight * 0.003,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),

                // Vector2.png — navigate to CustomerScreen
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CustomerScreen(),
                      ),
                    );
                  },
                  child: Image.asset('assets/Vector2.png',
                    width: iconSize, height: iconSize,
                    fit: BoxFit.contain),
                ),

                // Frame.png
                Image.asset('assets/Frame.png',
                  width: iconSize, height: iconSize,
                  fit: BoxFit.contain),

                // Frame2.png
                Image.asset('assets/Frame2.png',
                  width: iconSize, height: iconSize,
                  fit: BoxFit.contain),

              ],
            ),
          ),
        ),

        body: Column(
          children: [

            // ══════════════════════════════════════
            // STATUS BAR — responsive height
            // ══════════════════════════════════════
            Container(
              width: double.infinity,
              height: statusBarH,
              color: const Color(0xFFFFFFFF),
            ),

            // ══════════════════════════════════════
            // APP BAR — responsive height
            // ══════════════════════════════════════
            Container(
              width: screenWidth,
              height: appBarH,
              color: const Color(0xFF5009A7),
              child: Stack(
                children: [

                  // Menu icon
                  Positioned(
                    top: screenHeight * 0.016,
                    left: screenWidth * 0.033,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SlideMenuScreen(),
                          ),
                        );
                      },
                      child: SizedBox(
                        width: screenWidth * 0.095,
                        height: screenWidth * 0.095,
                        child: Icon(Icons.menu,
                          color: Colors.white,
                          size: screenWidth * 0.072),
                      ),
                    ),
                  ),

                  // Bell icon
                  Positioned(
                    top: screenHeight * 0.016,
                    right: screenWidth * 0.033,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotificationScreen(),
                          ),
                        );
                      },
                      child: SizedBox(
                        width: screenWidth * 0.088,
                        height: screenWidth * 0.088,
                        child: Image.asset('assets/Group.png',
                          fit: BoxFit.contain),
                      ),
                    ),
                  ),

                  // Shop name + date
                  Positioned(
                    top: appBarH * 0.38,
                    left: screenWidth * 0.04,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Lakshmi Gold & Jewels',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: screenWidth * 0.051,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFCB9F42),
                            height: 1.0,
                          )),
                        SizedBox(height: screenHeight * 0.012),
                        Text('Today: 04 Mar 2026',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: screenWidth * 0.033,
                            fontWeight: FontWeight.w400,
                            color: const Color(0x99FFFFFF),
                            height: 1.0,
                          )),
                      ],
                    ),
                  ),

                  // Ticker bar
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Container(
                      height: tickerH,
                      color: const Color(0xFF000000),
                      alignment: Alignment.centerLeft,
                      child: SingleChildScrollView(
                        controller: _tickerController,
                        scrollDirection: Axis.horizontal,
                        physics: const NeverScrollableScrollPhysics(),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.033),
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: screenWidth * 0.031),
                              children: const [
                                TextSpan(text: '22K Gold', style: TextStyle(color: Color(0xFFCB9F42), fontWeight: FontWeight.w600)),
                                TextSpan(text: ' : ₹7,250 / gram -   - ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w400)),
                                TextSpan(text: '24K Gold', style: TextStyle(color: Color(0xFFCB9F42), fontWeight: FontWeight.w600)),
                                TextSpan(text: ' : ₹7,910 / gram - ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w400)),
                                TextSpan(text: 'Last Updated : Today 10:30 AM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300)),
                                TextSpan(text: '          22K Gold', style: TextStyle(color: Color(0xFFCB9F42), fontWeight: FontWeight.w600)),
                                TextSpan(text: ' : ₹7,250 / gram -   - ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w400)),
                                TextSpan(text: '24K Gold', style: TextStyle(color: Color(0xFFCB9F42), fontWeight: FontWeight.w600)),
                                TextSpan(text: ' : ₹7,910 / gram - ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w400)),
                                TextSpan(text: 'Last Updated : Today 10:30 AM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),

            // ══════════════════════════════════════
            // SCROLLABLE BODY
            // ══════════════════════════════════════
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ════════════════════════════════
                    // SEARCH → ADD NEW PAWN
                    // ════════════════════════════════
                    Container(
                      width: double.infinity,
                      color: const Color(0xFFFFFFFF),
                      padding: EdgeInsets.symmetric(
                        horizontal: hPad,
                        vertical: screenHeight * 0.025,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Search Box
                          Container(
                            width: double.infinity,
                            height: searchH,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFE0E0E0), width: 1),
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: screenWidth * 0.033),
                                SizedBox(
                                  width: screenWidth * 0.044,
                                  height: screenWidth * 0.044,
                                  child: Image.asset('assets/search.png',
                                    fit: BoxFit.contain)),
                                SizedBox(width: screenWidth * 0.025),
                                Expanded(
                                  child: TextField(
                                    controller: _searchController,
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: screenWidth * 0.031),
                                    decoration: InputDecoration(
                                      hintText: 'Search by name , mobile , Id',
                                      hintStyle: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: screenWidth * 0.031,
                                        color: const Color(0xFF7A8F8B)),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.02),

                          // Info Card
                          Container(
                            width: double.infinity,
                            height: infoCardH,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2F2F2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFE0E0E0), width: 1),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(width: screenWidth * 0.044),
                                SizedBox(
                                  width: screenWidth * 0.066,
                                  height: screenWidth * 0.066,
                                  child: Image.asset('assets/shield.png',
                                    fit: BoxFit.contain)),
                                SizedBox(width: screenWidth * 0.033),
                                Expanded(
                                  child: Text(
                                    'Handle customer jewellery pledges quickly and keep all shop records organized.',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: screenWidth * 0.031,
                                      fontWeight: FontWeight.w300,
                                      color: const Color(0xFF000000),
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.033),
                              ],
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.015),

                          // Dots
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: screenWidth * 0.107,
                                height: screenHeight * 0.004,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFCB9F42),
                                  borderRadius: BorderRadius.circular(4)),
                              ),
                              SizedBox(width: screenWidth * 0.015),
                              Container(
                                width: screenWidth * 0.062,
                                height: screenHeight * 0.004,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD9D9D9),
                                  borderRadius: BorderRadius.circular(4)),
                              ),
                            ],
                          ),

                          SizedBox(height: screenHeight * 0.02),

                          // Add New Pawn Button
                          SizedBox(
                            width: double.infinity,
                            height: btnH,
                            child: ElevatedButton(
                              onPressed: () {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: Colors.transparent,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(16),
                                    ),
                                  ),
                                  builder: (_) => const FrameScreen(),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF5009A7),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add,
                                    color: Colors.white,
                                    size: screenWidth * 0.044),
                                  SizedBox(width: screenWidth * 0.015),
                                  Text('Add New Pawn',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: screenWidth * 0.031,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      letterSpacing: 0.12,
                                    )),
                                ],
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),

                    // ════════════════════════════════
                    // TOTAL LOANS + ACTIVE LOANS
                    // ════════════════════════════════
                    Container(
                      width: double.infinity,
                      color: const Color(0xFFF4F4F4),
                      padding: EdgeInsets.symmetric(
                        horizontal: hPad,
                        vertical: screenHeight * 0.02,
                      ),
                      child: Column(
                        children: [

                          // Total Loans — gold
                          Container(
                            width: double.infinity,
                            height: loanCardH,
                            decoration: BoxDecoration(
                              color: const Color(0xFFCB9F42),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.038),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(children: [
                                  SizedBox(
                                    width: screenWidth * 0.072,
                                    height: screenWidth * 0.072,
                                    child: Image.asset('assets/money bag.png',
                                      fit: BoxFit.contain)),
                                  SizedBox(width: screenWidth * 0.033),
                                  Text('Total Loans',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: screenWidth * 0.036,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    )),
                                ]),
                                SizedBox(
                                  width: screenWidth * 0.051,
                                  height: screenWidth * 0.051,
                                  child: Image.asset('assets/Frame3.png',
                                    fit: BoxFit.contain)),
                              ],
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.015),

                          // Active Loans — green
                          Container(
                            width: double.infinity,
                            height: loanCardH,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3DAB5E),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.038),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(children: [
                                  SizedBox(
                                    width: screenWidth * 0.072,
                                    height: screenWidth * 0.072,
                                    child: Image.asset('assets/money bag.png',
                                      fit: BoxFit.contain)),
                                  SizedBox(width: screenWidth * 0.033),
                                  Text('Active Loans',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: screenWidth * 0.036,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    )),
                                ]),
                                SizedBox(
                                  width: screenWidth * 0.051,
                                  height: screenWidth * 0.051,
                                  child: Image.asset('assets/Frame3.png',
                                    fit: BoxFit.contain)),
                              ],
                            ),
                          ),

                        ],
                      ),
                    ),

                    // ════════════════════════════════
                    // QUICK ACTIONS
                    // ════════════════════════════════
                    SizedBox(height: screenHeight * 0.02),
                    Container(
                      width: double.infinity,
                      color: const Color(0xFFFFFFFF),
                      padding: EdgeInsets.only(
                        left: hPad,
                        right: hPad,
                        top: screenHeight * 0.02,
                        bottom: screenHeight * 0.04,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text('Quick Actions',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: screenWidth * 0.041,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF000000),
                              letterSpacing: 0.16,
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.015),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildActionBox(
                                imagePath: 'assets/overdue.png',
                                label: 'Overdue',
                                imageSize: actionBoxSize * 0.51,
                                boxSize: actionBoxSize,
                                fontSize: screenWidth * 0.031,
                              ),
                              _buildActionBox(
                                imagePath: 'assets/rent.png',
                                label: 'Rental',
                                imageSize: actionBoxSize * 0.51,
                                boxSize: actionBoxSize,
                                fontSize: screenWidth * 0.031,
                                badgeCount: 2,
                              ),
                              _buildActionBox(
                                imagePath: 'assets/external link.png',
                                label: 'Extend',
                                imageSize: actionBoxSize * 0.46,
                                boxSize: actionBoxSize,
                                fontSize: screenWidth * 0.031,
                              ),
                              _buildActionBox(
                                imagePath: 'assets/calculator.png',
                                label: 'Calculation',
                                imageSize: actionBoxSize * 0.40,
                                boxSize: actionBoxSize,
                                fontSize: screenWidth * 0.031,
                              ),
                            ],
                          ),

                        ],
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

  // ── Quick Action Box — fully responsive ──────
  Widget _buildActionBox({
    required String imagePath,
    required String label,
    required double imageSize,
    required double boxSize,
    required double fontSize,
    int? badgeCount,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: boxSize,
              height: boxSize,
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: SizedBox(
                  width: imageSize,
                  height: imageSize,
                  child: Image.asset(imagePath, fit: BoxFit.contain),
                ),
              ),
            ),
            if (badgeCount != null)
              Positioned(
                top: -6, right: -6,
                child: Container(
                  width: boxSize * 0.28,
                  height: boxSize * 0.28,
                  decoration: const BoxDecoration(
                    color: Color(0xFFCB9F42),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text('$badgeCount',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: fontSize,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      )),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(label,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: fontSize,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF000000),
          )),
      ],
    );
  }
}