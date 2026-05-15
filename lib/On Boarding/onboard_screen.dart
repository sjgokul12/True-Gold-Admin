import 'package:flutter/material.dart';
import '../Login/login_screen.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _imageFade;
  late Animation<Offset> _imageSlide;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;
  late Animation<double> _buttonFade;

  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': 'assets/gold.png',
      'title': 'Manage Gold Pawn Easily',
      'subtitle': 'Register customers, record gold details, and create pawn transactions quickly from the app.',
    },
    {
      'image': 'assets/gold.png',
      'title': 'Track Loans & Customer Records',
      'subtitle': 'Monitor pawn transactions, payment status, and customer history anytime.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _setupAnimations();
    _controller.forward();
  }

  void _setupAnimations() {
    _imageFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _imageSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeOut),
      ),
    );
    _buttonFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );
  }

  // Next page — button or swipe
  void _onNextPressed() {
    if (_currentPage < _pages.length - 1) {
      setState(() => _currentPage++);
      _controller.reset();
      _controller.forward();
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  // Swipe left → next, swipe right → prev
  void _onSwipe(DragEndDetails details) {
    if (details.primaryVelocity == null) return;
    if (details.primaryVelocity! < -200) {
      // Swipe left — next page
      if (_currentPage < _pages.length - 1) {
        setState(() => _currentPage++);
        _controller.reset();
        _controller.forward();
      }
    } else if (details.primaryVelocity! > 200) {
      // Swipe right — previous page
      if (_currentPage > 0) {
        setState(() => _currentPage--);
        _controller.reset();
        _controller.forward();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPage];

    final double screenWidth  = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // GestureDetector — swipe left/right
        child: GestureDetector(
          onHorizontalDragEnd: _onSwipe,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: screenHeight * 0.052),

              // ── True Gold Logo ────────────────────────
              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.044),
                child: Image.asset(
                  'assets/true gold.png',
                  width: screenWidth * 0.336,
                  height: screenHeight * 0.028,
                  fit: BoxFit.contain,
                ),
              ),

              // ── Gold Image - CENTER ───────────────────
              Expanded(
                child: Center(
                  child: FadeTransition(
                    opacity: _imageFade,
                    child: SlideTransition(
                      position: _imageSlide,
                      child: Image.asset(
                        page['image']!,
                        width: screenWidth * 0.75,
                        height: screenHeight * 0.288,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),

              // ── Text Content ──────────────────────────
              FadeTransition(
                opacity: _textFade,
                child: SlideTransition(
                  position: _textSlide,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.066),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        // Title
                        Text(
                          page['title']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: screenWidth * 0.041,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF000000),
                            letterSpacing: 0.16,
                            height: 1.3,
                          ),
                        ),

                        SizedBox(height: screenHeight * 0.012),

                        // Subtitle — full text, no overflow cut
                        Text(
                          page['subtitle']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: screenWidth * 0.031,
                            fontWeight: FontWeight.w400,
                            color: const Color(0x99000000),
                            height: 1.5,
                            letterSpacing: 0.12,
                          ),
                        ),

                        SizedBox(height: screenHeight * 0.022),

                        // ── Dots Indicator ──────────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_pages.length, (index) {
                            final isActive = index == _currentPage;
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 3),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: isActive ? 44.5 : 24,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? const Color(0xFFCB9F42)
                                      : const Color(0xFFD9D9D9),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            );
                          }),
                        ),

                        SizedBox(height: screenHeight * 0.027),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Next Button ───────────────────────────
              FadeTransition(
                opacity: _buttonFade,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    screenWidth * 0.066,
                    0,
                    screenWidth * 0.066,
                    screenHeight * 0.04,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: screenHeight * 0.058,
                    child: ElevatedButton(
                      onPressed: _onNextPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5009A7),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Next',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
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
}