import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'customerdetails_screen.dart';

class CustomerScreen extends StatefulWidget {
  const CustomerScreen({super.key});

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Customer data list
  final List<Map<String, dynamic>> _customers = [
    {
      'name': 'Priya Sharma',
      'phone': '+91 98765 43210',
      'image': 'assets/Priya.png',
      'active': true,
      'overdue': true,
    },
    {
      'name': 'Ramesh Kumar',
      'phone': '+91 87654 32109',
      'image': 'assets/Ramesh.png',
      'active': true,
      'overdue': false,
    },
    {
      'name': 'Meena Patel',
      'phone': '+91 98765 43210',
      'image': 'assets/Meena.png',
      'active': false,
      'overdue': true,
    },
    {
      'name': 'Priya Sharma',
      'phone': '+91 98765 43210',
      'image': 'assets/Priya.png',
      'active': true,
      'overdue': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    // Responsive values
    final double hPad      = screenWidth  * 0.044;
    final double searchH   = screenHeight * 0.055;
    final double btnH      = screenHeight * 0.050;
    final double avatarR   = screenWidth  * 0.088;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFFFFFFF),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),

        // ── BOTTOM NAV ─────────────────────────────
        bottomNavigationBar: SafeArea(
          child: Container(
            width: double.infinity,
            height: 56,
            color: const Color(0xFF5009A7),
            child: Stack(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Home icon — tap panna home page
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Image.asset('assets/Vector4.png',
                          width: screenWidth * 0.085,
                          height: screenWidth * 0.080,
                          fit: BoxFit.contain),
                      ),
                    ),

                    // Customers icon — active, with underline
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/Vector3.png',
                          width: screenWidth * 0.062,
                          height: screenWidth * 0.062,
                          fit: BoxFit.contain),
                        const SizedBox(height: 2),
                        Image.asset('assets/Slider.png',
                          width: 10,
                          height: 2,
                          fit: BoxFit.contain),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Image.asset('assets/Frame.png',
                        width: screenWidth * 0.070,
                        height: screenWidth * 0.070,
                        fit: BoxFit.contain),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Image.asset('assets/Frame2.png',
                        width: screenWidth * 0.070,
                        height: screenWidth * 0.099,
                        fit: BoxFit.contain),
                    ),

                  ],
                ),
              ],
            ),
          ),
        ),

        body: Column(
          children: [

            // ── STATUS BAR ───────────────────────
            Container(
              width: double.infinity,
              height: screenHeight * 0.038,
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
                    child: Image.asset('assets/Frame7.png',
                      width: screenWidth * 0.062,
                      height: screenWidth * 0.062,
                      fit: BoxFit.contain),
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
                padding: EdgeInsets.symmetric(
                  horizontal: hPad,
                  vertical: screenHeight * 0.022,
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
                          Image.asset('assets/search.png',
                            width: screenWidth * 0.051,
                            height: screenWidth * 0.051,
                            fit: BoxFit.contain),
                          SizedBox(width: screenWidth * 0.025),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: screenWidth * 0.033),
                              decoration: InputDecoration(
                                hintText: 'Search by name , mobile , Id',
                                hintStyle: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: screenWidth * 0.033,
                                  color: const Color(0xFF7A8F8B)),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.020),

                    // Recent label
                    Text('Recent',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: screenWidth * 0.036,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF000000),
                      )),

                    SizedBox(height: screenHeight * 0.012),

                    // Customer cards
                    Container(
                      width: double.infinity,
                      color: Colors.white,
                      child: Column(
                        children: List.generate(_customers.length, (i) {
                          final c = _customers[i];
                          final bool isLast = i == _customers.length - 1;
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (_, _, _) =>
                                    const CustomerdetailsScreen(),
                                  transitionsBuilder: (_, anim, _, child) =>
                                    FadeTransition(opacity: anim, child: child),
                                  transitionDuration:
                                    const Duration(milliseconds: 200),
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 92,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6F6F6),
                                borderRadius: BorderRadius.circular(8),
                                border: isLast ? null : Border.all(
                                  color: const Color(0xFFF6F6F6),
                                  width: 0.3,
                                ),
                              ),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 0,
                                vertical: 6,
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.033,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [

                                  // Avatar
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(avatarR),
                                    child: Image.asset(
                                      c['image'],
                                      width: avatarR * 2,
                                      height: avatarR * 2,
                                      fit: BoxFit.cover),
                                  ),

                                  SizedBox(width: screenWidth * 0.033),

                                  // Name + phone + badges
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(c['name'],
                                          style: TextStyle(
                                            fontFamily: 'Inter',
                                            fontSize: screenWidth * 0.038,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF000000),
                                          )),
                                        SizedBox(height: screenHeight * 0.004),
                                        Text(c['phone'],
                                          style: TextStyle(
                                            fontFamily: 'Inter',
                                            fontSize: screenWidth * 0.031,
                                            fontWeight: FontWeight.w400,
                                            color: const Color(0xFF7A8F8B),
                                          )),
                                        SizedBox(height: screenHeight * 0.006),
                                        Wrap(
                                          spacing: screenWidth * 0.020,
                                          children: [
                                            if (c['active'])
                                              _buildBadge('1 Active',
                                                const Color(0xFFD4F5DC),
                                                const Color(0xFF006935),
                                                screenWidth),
                                            if (c['overdue'])
                                              _buildBadge('1 overdue',
                                                const Color(0xFFFFD6D6),
                                                const Color(0xFF690000),
                                                screenWidth),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Frame6.png
                                  Image.asset('assets/Frame6.png',
                                    width: screenWidth * 0.044,
                                    height: screenWidth * 0.044,
                                    fit: BoxFit.contain),

                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.030),

                    // Add New + View All buttons
                    Row(
                      children: [

                        Expanded(
                          child: SizedBox(
                            height: btnH,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF5009A7),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                                elevation: 0,
                              ),
                              child: Text('Add new',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: screenWidth * 0.036,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                )),
                            ),
                          ),
                        ),

                        SizedBox(width: screenWidth * 0.044),

                        Expanded(
                          child: SizedBox(
                            height: btnH,
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                  color: Color(0xFF5009A7), width: 1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              ),
                              child: Text('View all',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: screenWidth * 0.036,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF5009A7),
                                )),
                            ),
                          ),
                        ),

                      ],
                    ),

                    SizedBox(height: screenHeight * 0.020),

                  ],
                ),
              ),
            ),

          ],
        ),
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