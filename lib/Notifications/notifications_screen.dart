import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _fadeAnimations;

  final Color _primaryPurple = const Color(0xFF772B88);
  final Color _backgroundLight = const Color(0xFFECECEC);

  // Card layout per spec:
  // index 0 → Job Post  → white bg,    dot ✓
  // index 1 → Chat      → #ECECEC bg,  no dot
  // index 2 → Job Post  → #ECECEC bg,  no dot
  // index 3 → Chat      → white bg,    dot ✓
  final List<Map<String, dynamic>> _notifications = [
    {
      'type': 'job',
      'title': 'Job Post',
      'message': 'You post has been successfully reviewed and posted.',
      'date': '03/01/2025',
      'time': '12:43 pm',
      'isNew': true,
      'icon': 'assets/job post icon.png',
    },
    {
      'type': 'chat',
      'title': 'Chat',
      'message': 'You have a message from the user Ganesh, regarding your ...',
      'date': '03/01/2025',
      'time': '12:43 pm',
      'isNew': false,
      'icon': 'assets/Chat.png',
    },
    {
      'type': 'job',
      'title': 'Job Post',
      'message': 'You post has been successfully reviewed and posted.',
      'date': '03/01/2025',
      'time': '12:43 pm',
      'isNew': false,
      'icon': 'assets/job post icon.png',
    },
    {
      'type': 'chat',
      'title': 'Chat',
      'message': 'You have a message from the user Ganesh, regarding your ...',
      'date': '03/01/2025',
      'time': '12:43 pm',
      'isNew': true,
      'icon': 'assets/Chat.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _slideAnimations = List.generate(
      _notifications.length,
      (i) => Tween<Offset>(
        begin: const Offset(0.3, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            i * 0.15,
            (i * 0.15) + 0.5,
            curve: Curves.easeOutCubic,
          ),
        ),
      ),
    );

    _fadeAnimations = List.generate(
      _notifications.length,
      (i) => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            i * 0.15,
            (i * 0.15) + 0.5,
            curve: Curves.easeOut,
          ),
        ),
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showDatePicker() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: _primaryPurple,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      // Handle date filter
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final bottomPadding = mediaQuery.padding.bottom;

    // Scale factor based on design width 360
    final scaleFactor = (screenWidth / 360).clamp(0.8, 1.5);

    // Spec: height 87, icon same as old code
    final cardHeight = 87 * scaleFactor;
    final iconSize = 46 * scaleFactor;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          top: true,
          bottom: false,
          child: Column(
            children: [
              _buildAppBar(scaleFactor),
              Expanded(
                child: _buildBody(
                  scaleFactor: scaleFactor,
                  cardHeight: cardHeight,
                  iconSize: iconSize,
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNavBar(bottomPadding, scaleFactor),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // App Bar
  // ─────────────────────────────────────────────
  Widget _buildAppBar(double scaleFactor) {
    return Container(
      width: double.infinity,
      color: _primaryPurple,
      padding: EdgeInsets.symmetric(
        horizontal: 16 * scaleFactor,
        vertical: 14 * scaleFactor,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 24 * scaleFactor,
            ),
          ),
          SizedBox(width: 12 * scaleFactor),
          Text(
            'Notifications',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20 * scaleFactor,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Body
  // ─────────────────────────────────────────────
  Widget _buildBody({
    required double scaleFactor,
    required double cardHeight,
    required double iconSize,
  }) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: 16 * scaleFactor,
        vertical: 16 * scaleFactor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderRow(scaleFactor),
          SizedBox(height: 12 * scaleFactor),
          ...List.generate(_notifications.length, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 12 * scaleFactor),
              child: SlideTransition(
                position: _slideAnimations[index],
                child: FadeTransition(
                  opacity: _fadeAnimations[index],
                  child: _buildNotificationCard(
                    notification: _notifications[index],
                    index: index,
                    scaleFactor: scaleFactor,
                    cardHeight: cardHeight,
                    iconSize: iconSize,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Header Row
  // ─────────────────────────────────────────────
  Widget _buildHeaderRow(double scaleFactor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'New',
          style: TextStyle(
            color: _primaryPurple,
            fontSize: 16 * scaleFactor,
            fontWeight: FontWeight.w600,
          ),
        ),
        _buildPickDateButton(scaleFactor),
      ],
    );
  }

  Widget _buildPickDateButton(double scaleFactor) {
    return GestureDetector(
      onTap: _showDatePicker,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12 * scaleFactor,
          vertical: 8 * scaleFactor,
        ),
        decoration: BoxDecoration(
          color: _primaryPurple,
          borderRadius: BorderRadius.circular(8 * scaleFactor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/calendar_month.png',
              width: 18 * scaleFactor,
              height: 18 * scaleFactor,
              color: Colors.white,
              errorBuilder: (_, _, _) => Icon(
                Icons.calendar_month,
                color: Colors.white,
                size: 18 * scaleFactor,
              ),
            ),
            SizedBox(width: 6 * scaleFactor),
            Text(
              'Pick Date',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13 * scaleFactor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Notification Card
  // ─────────────────────────────────────────────
  Widget _buildNotificationCard({
    required Map<String, dynamic> notification,
    required int index,
    required double scaleFactor,
    required double cardHeight,
    required double iconSize,
  }) {
    // index 0 Job Post  → white
    // index 1 Chat      → #ECECEC
    // index 2 Job Post  → #ECECEC
    // index 3 Chat      → white
    final bool useGrayBg = (index == 1 || index == 2);
    final bool showDot = notification['isNew'] == true;
    final bool isJob = notification['type'] == 'job';

    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(minHeight: cardHeight),
        padding: EdgeInsets.symmetric(
          horizontal: 12 * scaleFactor,
          vertical: 14 * scaleFactor,
        ),
        decoration: BoxDecoration(
          color: useGrayBg ? _backgroundLight : Colors.white,
          borderRadius: BorderRadius.circular(8 * scaleFactor),
          boxShadow: const [
            BoxShadow(
              color: Color(0x40000000),
              offset: Offset(0, 1),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── Icon circle + dot ──
            _buildIconCircle(
              notification: notification,
              iconSize: iconSize,
              scaleFactor: scaleFactor,
              showDot: showDot,
              isJob: isJob,
            ),
            SizedBox(width: 12 * scaleFactor),

            // ── Content ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title left | Date + Time right — all ONE line
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Title + rocket emoji inline
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            notification['title'],
                            style: TextStyle(
                              fontSize: 13 * scaleFactor,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          if (isJob) ...[
                            SizedBox(width: 3 * scaleFactor),
                            Text(
                              '🚀',
                              style: TextStyle(fontSize: 12 * scaleFactor),
                            ),
                          ],
                        ],
                      ),
                      // Date + Time on same line, right-aligned
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            notification['date'],
                            style: TextStyle(
                              fontSize: 9 * scaleFactor,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(width: 5 * scaleFactor),
                          Text(
                            notification['time'],
                            style: TextStyle(
                              fontSize: 9 * scaleFactor,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 5 * scaleFactor),
                  // Message
                  Text(
                    notification['message'],
                    style: TextStyle(
                      fontSize: 11 * scaleFactor,
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: 6 * scaleFactor),

            // ── Chevron ──
            Icon(
              Icons.chevron_right,
              color: Colors.black54,
              size: 20 * scaleFactor,
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Icon Circle — dot top-left with small space
  // ─────────────────────────────────────────────
  Widget _buildIconCircle({
    required Map<String, dynamic> notification,
    required double iconSize,
    required double scaleFactor,
    required bool showDot,
    required bool isJob,
  }) {
    final double dotSize = 9 * scaleFactor;
    // Small gap between left edge of circle and dot
    final double dotLeftOffset = 2 * scaleFactor;
    // Small gap between top of circle and dot
    final double dotTopOffset = 3 * scaleFactor;

    return SizedBox(
      width: iconSize + dotSize,
      height: iconSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Circle — offset right so dot fits left of it
          Positioned(
            left: dotSize / 2,
            top: 0,
            child: Container(
              width: iconSize,
              height: iconSize,
              decoration: BoxDecoration(
                color: _primaryPurple,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(
                  notification['icon'],
                  width: iconSize * 0.5,
                  height: iconSize * 0.5,
                  color: Colors.white,
                  errorBuilder: (_, _, _) => Icon(
                    isJob ? Icons.send : Icons.chat_bubble_outline,
                    color: Colors.white,
                    size: iconSize * 0.45,
                  ),
                ),
              ),
            ),
          ),

          // Dot — top-left with small spacing from circle
          if (showDot)
            Positioned(
              top: dotTopOffset,
              left: dotLeftOffset,
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  color: _primaryPurple,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Bottom Navigation Bar
  // ─────────────────────────────────────────────
  Widget _buildBottomNavBar(double bottomPadding, double scaleFactor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        bottom: bottomPadding > 0 ? bottomPadding : 8 * scaleFactor,
        top: 10 * scaleFactor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem('assets/job post icon.png', Icons.send, scaleFactor),
          _buildNavItem(
              'assets/Appilication.png', Icons.article_outlined, scaleFactor),
          _buildNavItem(
              'assets/Chat.png', Icons.chat_bubble_outline, scaleFactor),
        ],
      ),
    );
  }

  Widget _buildNavItem(
      String assetPath, IconData fallbackIcon, double scaleFactor) {
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16 * scaleFactor),
        child: Image.asset(
          assetPath,
          width: 26 * scaleFactor,
          height: 26 * scaleFactor,
          color: Colors.black54,
          errorBuilder: (_, _, _) => Icon(
            fallbackIcon,
            size: 26 * scaleFactor,
            color: Colors.black54,
          ),
        ),
      ),
    );
  }
}