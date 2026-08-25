import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const OrmocSuperdomeApp());
}

class OrmocSuperdomeApp extends StatelessWidget {
  const OrmocSuperdomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ormoc City Superdome - Event Reservation System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B4D94),
          primary: const Color(0xFF0B4D94),
        ),
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );
  }
}

// ---------------------------------------------------------------------------
// COLOR PALETTE
// ---------------------------------------------------------------------------
class AppColors {
  static const Color primaryBlue = Color(0xFF0B4D94);
  static const Color darkBlueBar = Color(0xFF083A74);
  static const Color navyFooter = Color(0xFF06162E);
  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color prepareCardBg = Color(0xFF0F4482);
  static const Color prepareCardBorder = Color(0xFF1E5CA0);

  static const Color lguBlue = Color(0xFF1D4ED8);
  static const Color publicGreen = Color(0xFF16A34A);
  static const Color privateOrange = Color(0xFFF59E0B);
  static const Color blockedGray = Color(0xFF4B5563);
}

// ---------------------------------------------------------------------------
// MAIN LANDING PAGE
// ---------------------------------------------------------------------------
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _howItWorksKey = GlobalKey();
  final GlobalKey _whoCanReserveKey = GlobalKey();
  final GlobalKey _whatToPrepareKey = GlobalKey();
  final GlobalKey _calendarKey = GlobalKey();

  // -------------------------------------------------------------------------
  // CALENDAR STATE
  // -------------------------------------------------------------------------

  DateTime _calendarMonth = DateTime(
    DateTime.now().year,
    DateTime.now().month,
  );

  Timer? _calendarTimer;

  @override
  void initState() {
    super.initState();

    // Keeps the calendar synchronized with the real date.
    _calendarTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) {
        if (!mounted) return;

        final now = DateTime.now();

        setState(() {
          // Automatically switch to the current month
          // when the real month changes.
          if (_calendarMonth.year != now.year ||
              _calendarMonth.month != now.month) {
            _calendarMonth = DateTime(
              now.year,
              now.month,
            );
          }
        });
      },
    );
  }

  @override
  void dispose() {
    _calendarTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  // -------------------------------------------------------------------------
  // SCROLL
  // -------------------------------------------------------------------------

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;

    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  // -------------------------------------------------------------------------
  // CALENDAR NAVIGATION
  // -------------------------------------------------------------------------

  void _previousMonth() {
    setState(() {
      _calendarMonth = DateTime(
        _calendarMonth.year,
        _calendarMonth.month - 1,
      );
    });
  }

  void _nextMonth() {
    setState(() {
      _calendarMonth = DateTime(
        _calendarMonth.year,
        _calendarMonth.month + 1,
      );
    });
  }

  void _goToToday() {
    final now = DateTime.now();

    setState(() {
      _calendarMonth = DateTime(
        now.year,
        now.month,
      );
    });
  }

  bool _isToday(int year, int month, int day) {
    final now = DateTime.now();

    return now.year == year &&
        now.month == month &&
        now.day == day;
  }

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
  }

  // -------------------------------------------------------------------------
  // BUILD
  // -------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,

      // FIXED NAVBAR
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: _buildNavigationBar(context),
      ),

      // SCROLLABLE CONTENT
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildHeroSection(context),

            _buildHowToReserveSection(
              context,
              key: _howItWorksKey,
            ),

            _buildWhoCanReserveSection(
              context,
              key: _whoCanReserveKey,
            ),

            _buildWhatToPrepareSection(
              context,
              key: _whatToPrepareKey,
            ),

            _buildCalendarSection(
              context,
              key: _calendarKey,
            ),

            _buildReadyToReserveSection(context),

            _buildFooterSection(context),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // 1. NAVIGATION BAR
  // ===========================================================================

  Widget _buildNavigationBar(BuildContext context) {
  final width = MediaQuery.of(context).size.width;

  // Responsive breakpoints
  final bool isPhone = width < 600;
  final bool isTablet = width >= 600 && width < 1000;

  final double navbarHeight = isPhone
      ? 56
      : isTablet
          ? 62
          : 66;

  final double logoSize = isPhone
      ? 32
      : isTablet
          ? 36
          : 38;

  final double horizontalPadding = isPhone
      ? 12
      : isTablet
          ? 20
          : 32;

  return Material(
    color: AppColors.primaryBlue,
    elevation: 3,
    shadowColor: Colors.black.withOpacity(0.18),
    child: SafeArea(
      bottom: false,
      child: SizedBox(
        height: navbarHeight,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 1200,
              ),
              child: Row(
                children: [
                  // =========================================================
                  // LOGO
                  // =========================================================
                  _buildLogoImage(
                    size: logoSize,
                  ),

                  SizedBox(
                    width: isPhone ? 8 : 10,
                  ),

                  // =========================================================
                  // TITLE
                  // =========================================================
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ormoc City Superdome',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isPhone
                                ? 13
                                : isTablet
                                    ? 14
                                    : 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 2),

                        Text(
                          'Event Reservation System',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: const Color(0xCCFFFFFF),
                            fontSize: isPhone
                                ? 9
                                : isTablet
                                    ? 10
                                    : 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =========================================================
                  // PHONE / TABLET MENU
                  // =========================================================
                  if (width < 1000)
                    PopupMenuButton<String>(
                      tooltip: 'Menu',
                      padding: EdgeInsets.zero,
                      iconSize: isPhone ? 25 : 28,
                      icon: const Icon(
                        Icons.menu,
                        color: Colors.white,
                      ),
                      color: Colors.white,
                      elevation: 6,
                      offset: const Offset(0, 8),

                      onSelected: (value) {
                        switch (value) {
                          case 'how':
                            _scrollTo(_howItWorksKey);
                            break;

                          case 'calendar':
                            _scrollTo(_calendarKey);
                            break;

                          case 'about':
                            _scrollTo(_whoCanReserveKey);
                            break;

                          case 'prepare':
                            _scrollTo(_whatToPrepareKey);
                            break;

                          case 'login':
                            // Login navigation
                            break;

                          case 'register':
                            // Registration navigation
                            break;
                        }
                      },

                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: 'how',
                          child: Text('How It Works'),
                        ),

                        PopupMenuItem(
                          value: 'calendar',
                          child: Text('Calendar'),
                        ),

                        PopupMenuItem(
                          value: 'about',
                          child: Text('About'),
                        ),

                        PopupMenuItem(
                          value: 'prepare',
                          child: Text('What to Prepare'),
                        ),

                        PopupMenuDivider(),

                        PopupMenuItem(
                          value: 'login',
                          child: Text('Client Log In'),
                        ),

                        PopupMenuItem(
                          value: 'register',
                          child: Text('Register Free'),
                        ),
                      ],
                    )

                  // =========================================================
                  // DESKTOP / LARGE SCREEN
                  // =========================================================
                  else
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildNavLink(
                          'How It Works',
                          () => _scrollTo(_howItWorksKey),
                        ),

                        const SizedBox(width: 22),

                        _buildNavLink(
                          'Calendar',
                          () => _scrollTo(_calendarKey),
                        ),

                        const SizedBox(width: 22),

                        _buildNavLink(
                          'About',
                          () => _scrollTo(_whoCanReserveKey),
                        ),

                        const SizedBox(width: 24),

                        SizedBox(
                          height: 36,
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0x66FFFFFF),
                              ),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: const Text(
                              'Client Log In',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        SizedBox(
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.primaryBlue,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: const Text(
                              'Register Free',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

  Widget _buildNavLink(
    String title,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      hoverColor: Colors.transparent,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ===========================================================================
  // 2. HERO SECTION
  // ===========================================================================

  Widget _buildHeroSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 700;

    return Container(
      color: AppColors.primaryBlue,
      child: Column(
        children: [
          const SizedBox(height: 36),

          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Color(0x26000000),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: _buildLogoImage(size: 80),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0x22FFFFFF),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: const Color(0x44FFFFFF),
              ),
            ),
            child: const Text(
              'ONLINE RESERVATION PORTAL',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 18),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Reserve the Superdome\nfor Your Event',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 28 : 40,
                fontWeight: FontWeight.w800,
                height: 1.18,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'File, track, and manage event reservations at the Ormoc City\n'
              'Superdome — clear schedules, and orderly reviews.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xD9FFFFFF),
                fontSize: isMobile ? 14 : 16,
                height: 1.5,
              ),
            ),
          ),

          const SizedBox(height: 28),

          Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primaryBlue,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  'Create an Account',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: Color(0x66FFFFFF),
                    width: 1.2,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Client Log In',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 52),

          Container(
            width: double.infinity,
            color: AppColors.darkBlueBar,
            padding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 20,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: isMobile
                    ? Column(
                        children: [
                          _buildInfoStripItem(
                            'Ormoc City, Leyte',
                          ),
                          const SizedBox(height: 8),
                          _buildInfoStripItemRich(
                            'Capacity: ',
                            '5,000 seats',
                            '',
                          ),
                          const SizedBox(height: 8),
                          _buildInfoStripItemRich(
                            'Open: ',
                            '8:00 AM – 5:00 PM',
                            ' · Monday to Friday',
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly,
                        children: [
                          Flexible(
                            child: _buildInfoStripItem(
                              'Ormoc City, Leyte',
                            ),
                          ),
                          Container(
                            height: 18,
                            width: 1,
                            color: const Color(0x33FFFFFF),
                          ),
                          Flexible(
                            child: _buildInfoStripItemRich(
                              'Capacity: ',
                              '5,000 seats',
                              '',
                            ),
                          ),
                          Container(
                            height: 18,
                            width: 1,
                            color: const Color(0x33FFFFFF),
                          ),
                          Flexible(
                            child: _buildInfoStripItemRich(
                              'Open: ',
                              '8:00 AM – 5:00 PM',
                              ' · Monday to Friday',
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoStripItem(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xE6FFFFFF),
        fontSize: 13,
      ),
    );
  }

  Widget _buildInfoStripItemRich(
    String prefix,
    String boldPart,
    String suffix,
  ) {
    return Text.rich(
      TextSpan(
        text: prefix,
        style: const TextStyle(
          color: Color(0xD9FFFFFF),
          fontSize: 13,
        ),
        children: [
          TextSpan(
            text: boldPart,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (suffix.isNotEmpty)
            TextSpan(
              text: suffix,
              style: const TextStyle(
                color: Color(0xD9FFFFFF),
              ),
            ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 3. HOW TO RESERVE
  // ===========================================================================

  Widget _buildHowToReserveSection(
    BuildContext context, {
    Key? key,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    final steps = [
      {
        'num': '1',
        'title': 'Register',
        'desc':
            'Create an account and complete Didit ID verification.',
      },
      {
        'num': '2',
        'title': 'Get Verified',
        'desc':
            'If your ID checks pass completely, the account can be verified automatically. Otherwise an administrator reviews it.',
      },
      {
        'num': '3',
        'title': 'File a Request',
        'desc':
            'Fill in your event details — date, time, type, and required resources.',
      },
      {
        'num': '4',
        'title': 'Receive Statement of Account',
        'desc':
            'A Statement of Account is issued. Pay at the City Treasurer\'s Office.',
      },
      {
        'num': '5',
        'title': 'Upload Receipt',
        'desc':
            'Upload your Official Receipt and wait for final confirmation from the Superdome.',
      },
    ];

    return Container(
      key: key,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 60,
        horizontal: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            children: [
              const Text(
                'How to Reserve the Superdome',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Five simple steps from registration to your confirmed event day.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 48),
              if (!isMobile)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: steps.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;

                    return Expanded(
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 2,
                                      color: index == 0
                                          ? Colors.transparent
                                          : const Color(0xFFCBD5E1),
                                    ),
                                  ),
                                  const SizedBox(width: 40),
                                  Expanded(
                                    child: Container(
                                      height: 2,
                                      color: index == steps.length - 1
                                          ? Colors.transparent
                                          : const Color(0xFFCBD5E1),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primaryBlue,
                                ),
                                child: Center(
                                  child: Text(
                                    item['num']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Text(
                            item['title']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppColors.textDark,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                            ),
                            child: Text(
                              item['desc']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 12.5,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                )
              else
                Column(
                  children: steps.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primaryBlue,
                            ),
                            child: Center(
                              child: Text(
                                item['num']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title']!,
                                  style: const TextStyle(
                                    color: AppColors.textDark,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['desc']!,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 13,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // 4. WHO CAN RESERVE
  // ===========================================================================

  Widget _buildWhoCanReserveSection(
    BuildContext context, {
    Key? key,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 850;

    return Container(
      key: key,
      color: AppColors.lightBg,
      padding: const EdgeInsets.symmetric(
        vertical: 60,
        horizontal: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1050),
          child: Column(
            children: [
              const Text(
                'Who Can Reserve?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'The Superdome is available to individuals, organizations, and\n'
                'government units for a wide range of events.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 36),
              if (!isMobile)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildWhoCanCard(
                        title: 'LGU / Government',
                        description:
                            'City and barangay government activities, public ceremonies, and community programs.',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildWhoCanCard(
                        title: 'Schools & Organizations',
                        description:
                            'Academic competitions, graduations, conventions, and civic organization events.',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildWhoCanCard(
                        title: 'Private Events',
                        description:
                            'Concerts, expos, trade fairs, corporate events, and large private gatherings.',
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    _buildWhoCanCard(
                      title: 'LGU / Government',
                      description:
                          'City and barangay government activities, public ceremonies, and community programs.',
                    ),
                    const SizedBox(height: 16),
                    _buildWhoCanCard(
                      title: 'Schools & Organizations',
                      description:
                          'Academic competitions, graduations, conventions, and civic organization events.',
                    ),
                    const SizedBox(height: 16),
                    _buildWhoCanCard(
                      title: 'Private Events',
                      description:
                          'Concerts, expos, trade fairs, corporate events, and large private gatherings.',
                    ),
                  ],
                ),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFBFDBFE),
                  ),
                ),
                child: const Text.rich(
                  TextSpan(
                    text: 'What do I need? ',
                    style: TextStyle(
                      color: Color(0xFF1D4ED8),
                      fontWeight: FontWeight.bold,
                      fontSize: 13.5,
                    ),
                    children: [
                      TextSpan(
                        text:
                            'A valid government-issued ID (PhilSys, Passport, Driver\'s License, SSS, GSIS, UMID, Voter\'s ID, or PhilHealth ID) is required to verify your account. School IDs and company IDs are ',
                        style: TextStyle(
                          color: Color(0xFF1E40AF),
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      TextSpan(
                        text: 'not accepted.',
                        style: TextStyle(
                          color: Color(0xFF1E40AF),
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

  Widget _buildWhoCanCard({
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 26,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.cardBorder,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 5. WHAT TO PREPARE
  // ===========================================================================

  Widget _buildWhatToPrepareSection(
    BuildContext context, {
    Key? key,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 750;

    final prepareItems = [
      {
        'title': 'Valid Government ID',
        'desc':
            'Scanned through Didit during registration (PhilSys, Passport, Driver\'s License, and similar).',
      },
      {
        'title': 'Payment at City Treasurer',
        'desc':
            'After receiving your SOA, pay at the Ormoc City Treasurer\'s Office. No online payment is processed here.',
      },
      {
        'title': 'Event Details',
        'desc':
            'Date, start & end time, expected number of attendees, and a brief event description.',
      },
      {
        'title': 'Official Receipt (OR)',
        'desc':
            'After payment, scan or photograph your OR and upload it through this system to confirm your booking.',
      },
    ];

    return Container(
      key: key,
      color: AppColors.primaryBlue,
      padding: const EdgeInsets.symmetric(
        vertical: 60,
        horizontal: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            children: [
              const Text(
                'What to Prepare',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Have these ready before and after you file your reservation.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xD9FFFFFF),
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 40),
              if (!isMobile)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          _buildPrepareCard(prepareItems[0]),
                          const SizedBox(height: 20),
                          _buildPrepareCard(prepareItems[2]),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        children: [
                          _buildPrepareCard(prepareItems[1]),
                          const SizedBox(height: 20),
                          _buildPrepareCard(prepareItems[3]),
                        ],
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: prepareItems.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: 16,
                      ),
                      child: _buildPrepareCard(item),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrepareCard(Map<String, String> item) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.prepareCardBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.prepareCardBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item['title']!,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item['desc']!,
            style: const TextStyle(
              color: Color(0xFFDBEAFE),
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
// 6. VENUE AVAILABILITY CALENDAR
// ===========================================================================
Widget _buildCalendarSection(
  BuildContext context, {
  Key? key,
}) {
  return Container(
    key: key,
    width: double.infinity,
    color: AppColors.lightBg,
    padding: const EdgeInsets.symmetric(
      vertical: 60,
      horizontal: 16,
    ),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 950,
        ),
        child: Column(
          children: [
            const Text(
              'Venue Availability Calendar',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'See the current calendar. Log in to reserve an open date.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 15,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 30),

            // Calendar Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.cardBorder,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x08000000),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildCalendarToolbar(),

                  const Divider(
                    height: 1,
                    color: AppColors.cardBorder,
                  ),

                  _buildCalendarGrid(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Text.rich(
              TextSpan(
                text:
                    'Log in as a client to click an open date and start your reservation. ',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 13,
                ),
                children: [
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: InkWell(
                      onTap: () {},
                      child: const Text(
                        'Client Log In',
                        style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const TextSpan(text: ' · '),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: InkWell(
                      onTap: () {},
                      child: const Text(
                        'Register',
                        style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}

// ---------------------------------------------------------------------------
// CALENDAR TOOLBAR
// ---------------------------------------------------------------------------
Widget _buildCalendarToolbar() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final isMobile = constraints.maxWidth < 600;

      if (isMobile) {
        return Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              // Month title
              Text(
                '${_monthName(_calendarMonth.month)} ${_calendarMonth.year}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _calendarToolbarButton(
                    icon: Icons.chevron_left,
                    onPressed: _previousMonth,
                  ),

                  const SizedBox(width: 6),

                  OutlinedButton(
                    onPressed: _goToToday,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(58, 34),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      side: const BorderSide(
                        color: AppColors.cardBorder,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text(
                      'Today',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),

                  const SizedBox(width: 6),

                  _calendarToolbarButton(
                    icon: Icons.chevron_right,
                    onPressed: _nextMonth,
                  ),
                ],
              ),
            ],
          ),
        );
      }

      // Desktop toolbar
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _calendarToolbarButton(
                  icon: Icons.chevron_left,
                  onPressed: _previousMonth,
                ),

                const SizedBox(width: 6),

                _calendarToolbarButton(
                  icon: Icons.chevron_right,
                  onPressed: _nextMonth,
                ),

                const SizedBox(width: 8),

                OutlinedButton(
                  onPressed: _goToToday,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(54, 34),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                    ),
                    side: const BorderSide(
                      color: AppColors.cardBorder,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: const Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ),

            Text(
              '${_monthName(_calendarMonth.month)} ${_calendarMonth.year}',
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            Row(
              children: [
                _calendarViewButton(
                  'Month',
                  active: true,
                ),
                _calendarViewButton('Week'),
                _calendarViewButton(
                  'List',
                  right: true,
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

// ---------------------------------------------------------------------------
// TOOLBAR BUTTON
// ---------------------------------------------------------------------------
Widget _calendarToolbarButton({
  required IconData icon,
  required VoidCallback onPressed,
}) {
  return OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      minimumSize: const Size(34, 34),
      padding: EdgeInsets.zero,
      side: const BorderSide(
        color: AppColors.cardBorder,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    ),
    child: Icon(
      icon,
      size: 18,
      color: AppColors.textDark,
    ),
  );
}

// ---------------------------------------------------------------------------
// CALENDAR VIEW BUTTON
// ---------------------------------------------------------------------------
Widget _calendarViewButton(
  String text, {
  bool active = false,
  bool right = false,
}) {
  return active
      ? ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size(54, 34),
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
            ),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.horizontal(
                left: const Radius.circular(4),
                right: right
                    ? const Radius.circular(4)
                    : Radius.zero,
              ),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        )
      : OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            minimumSize: Size(
              text == 'Week' ? 50 : 44,
              34,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
            ),
            side: const BorderSide(
              color: AppColors.cardBorder,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.horizontal(
                left: Radius.zero,
                right: right
                    ? const Radius.circular(4)
                    : Radius.zero,
              ),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textDark,
            ),
          ),
        );
}

// ---------------------------------------------------------------------------
// RESPONSIVE CALENDAR GRID
// ---------------------------------------------------------------------------
Widget _buildCalendarGrid() {
  final daysOfWeek = [
    'SUN',
    'MON',
    'TUE',
    'WED',
    'THU',
    'FRI',
    'SAT',
  ];

  final firstDayOfMonth = DateTime(
    _calendarMonth.year,
    _calendarMonth.month,
    1,
  );

  final lastDayOfMonth = DateTime(
    _calendarMonth.year,
    _calendarMonth.month + 1,
    0,
  );

  final startingWeekday =
      firstDayOfMonth.weekday % 7;

  final daysInMonth = lastDayOfMonth.day;

  const totalCells = 42;

  final List<_DayData> days = [];

  for (int index = 0; index < totalCells; index++) {
    final dayNumber =
        index - startingWeekday + 1;

    if (dayNumber < 1) {
      final previousMonth = DateTime(
        _calendarMonth.year,
        _calendarMonth.month,
        0,
      );

      final previousMonthDay =
          previousMonth.day + dayNumber;

      days.add(
        _DayData(
          previousMonthDay,
          year: previousMonth.year,
          month: previousMonth.month,
          isOtherMonth: true,
        ),
      );
    } else if (dayNumber > daysInMonth) {
      final nextMonth = DateTime(
        _calendarMonth.year,
        _calendarMonth.month + 1,
        dayNumber - daysInMonth,
      );

      days.add(
        _DayData(
          dayNumber - daysInMonth,
          year: nextMonth.year,
          month: nextMonth.month,
          isOtherMonth: true,
        ),
      );
    } else {
      days.add(
        _DayData(
          dayNumber,
          year: _calendarMonth.year,
          month: _calendarMonth.month,
          isToday: _isToday(
            _calendarMonth.year,
            _calendarMonth.month,
            dayNumber,
          ),
        ),
      );
    }
  }

  final List<Widget> rows = [];

  for (int i = 0; i < days.length; i += 7) {
    rows.add(
      _buildWeekRow(
        days.sublist(i, i + 7),
      ),
    );
  }

  return LayoutBuilder(
    builder: (context, constraints) {
      final availableWidth = constraints.maxWidth;

      return Column(
        children: [
          // ---------------------------------------------------------------
          // DAYS OF WEEK
          // ---------------------------------------------------------------
          Container(
            color: const Color(0xFFF8FAFC),
            child: Row(
              children: daysOfWeek.map((day) {
                return Expanded(
                  child: Container(
                    height: 34,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: Color(0x99E2E8F0),
                        ),
                        bottom: BorderSide(
                          color: AppColors.cardBorder,
                        ),
                      ),
                    ),
                    child: Text(
                      day,
                      style: TextStyle(
                        color: const Color(0xFF475569),
                        fontSize:
                            availableWidth < 400 ? 9 : 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing:
                            availableWidth < 400 ? 0 : 0.5,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // ---------------------------------------------------------------
          // CALENDAR WEEKS
          // ---------------------------------------------------------------
          ...rows,
        ],
      );
    },
  );
}

// ---------------------------------------------------------------------------
// CALENDAR WEEK ROW
// ---------------------------------------------------------------------------
Widget _buildWeekRow(List<_DayData> days) {
  return LayoutBuilder(
    builder: (context, constraints) {
      final cellWidth = constraints.maxWidth / 7;

      final isMobile = constraints.maxWidth < 600;

      final cellHeight = isMobile
          ? (cellWidth * 0.85).clamp(52.0, 72.0)
          : 96.0;

      final circleSize = isMobile ? 24.0 : 26.0;

      return Row(
        children: days.map((day) {
          return Expanded(
            child: Container(
              height: cellHeight,
              padding: EdgeInsets.all(
                isMobile ? 4 : 6,
              ),
              decoration: BoxDecoration(
                color: day.isToday
                    ? const Color(0xFFEFF6FF)
                    : Colors.white,
                border: const Border(
                  right: BorderSide(
                    color: AppColors.cardBorder,
                    width: 0.8,
                  ),
                  bottom: BorderSide(
                    color: AppColors.cardBorder,
                    width: 0.8,
                  ),
                ),
              ),
              child: Align(
                alignment: Alignment.topRight,
                child: day.isToday
                    ? Container(
                        width: circleSize,
                        height: circleSize,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryBlue,
                        ),
                        child: Center(
                          child: Text(
                            '${day.day}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize:
                                  isMobile ? 10 : 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                    : Text(
                        '${day.day}',
                        style: TextStyle(
                          color: day.isOtherMonth
                              ? const Color(0xFF94A3B8)
                              : AppColors.textDark,
                          fontSize:
                              isMobile ? 10 : 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
              ),
            ),
          );
        }).toList(),
      );
    },
  );
}

  // ===========================================================================
  // 7. READY TO RESERVE
  // ===========================================================================

  Widget _buildReadyToReserveSection(
    BuildContext context,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      width: double.infinity,
      color: AppColors.primaryBlue,
      padding: const EdgeInsets.symmetric(
        vertical: 60,
        horizontal: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              Text(
                'Ready to Reserve Your Date?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 24 : 32,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Create your free account now and start the reservation process\n'
                'in minutes.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xD9FFFFFF),
                  fontSize: isMobile ? 14 : 16,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primaryBlue,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      'Create an Account',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0x66FFFFFF),
                        width: 1.2,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'Client Log In',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // 8. FOOTER
  // ===========================================================================

  Widget _buildFooterSection(
    BuildContext context,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return Container(
      color: AppColors.navyFooter,
      padding: const EdgeInsets.only(
        top: 50,
        bottom: 30,
        left: 24,
        right: 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            children: [
              if (!isMobile)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          _buildLogoImage(size: 40),
                          const SizedBox(height: 14),
                          const Text(
                            'Ormoc City Superdome',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Ormoc City, Leyte',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Open 8:00 AM – 5:00 PM, Monday to Friday',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'RESERVATION',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.1,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _buildFooterLink(
                            'Create an Account',
                          ),
                          _buildFooterLink('Log In'),
                          _buildFooterLink(
                            'How It Works',
                            onTap: () => _scrollTo(
                              _howItWorksKey,
                            ),
                          ),
                          _buildFooterLink(
                            'View Calendar',
                            onTap: () => _scrollTo(
                              _calendarKey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'INFORMATION',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.1,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _buildFooterLink(
                            'About the Superdome',
                          ),
                          _buildFooterLink(
                            'Who Can Reserve',
                            onTap: () => _scrollTo(
                              _whoCanReserveKey,
                            ),
                          ),
                          _buildFooterLink(
                            'What to Prepare',
                            onTap: () => _scrollTo(
                              _whatToPrepareKey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLogoImage(size: 40),
                    const SizedBox(height: 12),

                    const Text(
                      'Ormoc City Superdome',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Ormoc City, Leyte',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Open 8:00 AM – 5:00 PM, Monday to Friday',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'RESERVATION',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),

                    const SizedBox(height: 10),

                    _buildFooterLink(
                      'Create an Account',
                    ),
                    _buildFooterLink('Log In'),
                    _buildFooterLink(
                      'How It Works',
                      onTap: () => _scrollTo(
                        _howItWorksKey,
                      ),
                    ),
                    _buildFooterLink(
                      'View Calendar',
                      onTap: () => _scrollTo(
                        _calendarKey,
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'INFORMATION',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),

                    const SizedBox(height: 10),

                    _buildFooterLink(
                      'About the Superdome',
                    ),
                    _buildFooterLink(
                      'Who Can Reserve',
                      onTap: () => _scrollTo(
                        _whoCanReserveKey,
                      ),
                    ),
                    _buildFooterLink(
                      'What to Prepare',
                      onTap: () => _scrollTo(
                        _whatToPrepareKey,
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 40),

              const Divider(
                color: Color(0xFF1E293B),
                height: 1,
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment:
                      WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 8,
                  children: const [
                    Text(
                      '© 2026 City Government of Ormoc — Ormoc City Superdome',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      'Powered by eDome Reservation System',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooterLink(
    String text, {
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap ?? () {},
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFFE2E8F0),
            fontSize: 13.5,
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // LOGO
  // ===========================================================================

  Widget _buildLogoImage({
    required double size,
  }) {
    return ClipOval(
      child: Image.asset(
        'assets/eDomelogo.jpg',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Image.asset(
            'assets/images/eDomelogo.jpg',
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(
                    color: AppColors.primaryBlue,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.account_balance,
                    color: AppColors.primaryBlue,
                    size: size * 0.55,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// CALENDAR DATA MODEL
// ---------------------------------------------------------------------------

class _DayData {
  final int day;
  final int year;
  final int month;
  final bool isOtherMonth;
  final bool isToday;

  _DayData(
    this.day, {
    required this.year,
    required this.month,
    this.isOtherMonth = false,
    this.isToday = false,
  });
}