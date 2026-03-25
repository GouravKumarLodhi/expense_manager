import 'dart:async';

import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class CompanyAboutPage extends StatefulWidget {
  const CompanyAboutPage({super.key});

  @override
  State<CompanyAboutPage> createState() => _CompanyAboutPageState();
}

class _CompanyAboutPageState extends State<CompanyAboutPage>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  List<Animation<Offset>> _slideAnimations = [];
  List<Animation<double>> _fadeAnimations = [];
  final int _itemCount = 15;
  bool _isInitialized = false;

  // Scroll related variables
  final ScrollController _scrollController = ScrollController();
  bool _showBackButton = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _initAnimations();
      }
    });
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    // Check scroll position
    final currentScroll = _scrollController.position.pixels;

    if (currentScroll > 50) {
      // Scrolled down more than 50px - hide button
      if (_showBackButton) {
        setState(() {
          _showBackButton = false;
        });
      }
    } else {
      // At top or near top - show button
      if (!_showBackButton) {
        setState(() {
          _showBackButton = true;
        });
      }
    }
  }

  void _initAnimations() {
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _slideAnimations = List.generate(_itemCount, (index) {
      final start = index * 0.05;
      final end = start + 0.4;
      return Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _mainController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );
    });

    _fadeAnimations = List.generate(_itemCount, (index) {
      final start = index * 0.05;
      final end = start + 0.4;
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _mainController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    _mainController.forward();
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  void dispose() {
    _mainController?.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF0A2540),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController, // Attach scroll controller
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 36), // Space for back button

                  SlideTransition(
                    position: _slideAnimations[0],
                    child: FadeTransition(
                      opacity: _fadeAnimations[0],
                      child: const _HeroDescription(),
                    ),
                  ),

                  const SizedBox(height: 24),
                  SlideTransition(
                    position: _slideAnimations[1],
                    child: FadeTransition(
                      opacity: _fadeAnimations[1],
                      child: const _MissionVisionSection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SlideTransition(
                    position: _slideAnimations[2],
                    child: FadeTransition(
                      opacity: _fadeAnimations[2],
                      child: const _FounderSection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SlideTransition(
                    position: _slideAnimations[3],
                    child: FadeTransition(
                      opacity: _fadeAnimations[3],
                      child: const _StatsSection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SlideTransition(
                    position: _slideAnimations[4],
                    child: FadeTransition(
                      opacity: _fadeAnimations[4],
                      child: const _ValuesSection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SlideTransition(
                    position: _slideAnimations[5],
                    child: FadeTransition(
                      opacity: _fadeAnimations[5],
                      child: const _ApproachSection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SlideTransition(
                    position: _slideAnimations[6],
                    child: FadeTransition(
                      opacity: _fadeAnimations[6],
                      child: const _TestimonialSection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SlideTransition(
                    position: _slideAnimations[9],
                    child: FadeTransition(
                      opacity: _fadeAnimations[9],
                      child: const _CTASection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SlideTransition(
                    position: _slideAnimations[8],
                    child: FadeTransition(
                      opacity: _fadeAnimations[8],
                      child: const SocialSection(),
                    ),
                  ),

                  const SizedBox(height: 40),
                ]),
              ),
            ],
          ),

          // Animated Back Button - Hide/Show on Scroll
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            top: _showBackButton ? 0 : -80, // Hide by moving up
            left: 0,
            right: 0,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _showBackButton ? 1.0 : 0.0,
              child: SafeArea(
                child: Container(
                  height: 60,
                  padding: const EdgeInsets.only(left: 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.keyboard_backspace, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.all(8),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}




// ==================== HERO DESCRIPTION ====================
class _HeroDescription extends StatefulWidget {
  const _HeroDescription();

  @override
  State<_HeroDescription> createState() => _HeroDescriptionState();
}

class _HeroDescriptionState extends State<_HeroDescription>
    with TickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;
  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.6, end: 1).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: -3, end: 3).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_glowAnimation, _floatAnimation]),
      builder: (context, child) {
        final glowValue = _glowAnimation.value;
        final floatValue = _floatAnimation.value;

        return Transform.translate(
          offset: Offset(0, floatValue),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: Stack(
              children: [
                // Outer Glow
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3B82F6).withValues(alpha: 0.15 * glowValue),
                        blurRadius: 30 * glowValue,
                        spreadRadius: 5 * glowValue,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                ),
                // Main Card with Light Transparent Background
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: Colors.white.withValues(alpha: 0.95),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: Stack(
                      children: [
                        // Soft Gradient Overlay
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.white.withValues(alpha: 0.98),
                                  const Color(0xFFF8FAFF).withValues(alpha: 0.95),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Decorative Light Circles
                        ...List.generate(3, (index) {
                          return Positioned(
                            top: 50 + index * 100,
                            right: -30 - index * 20,
                            child: Container(
                              width: 120 + index * 40,
                              height: 120 + index * 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF3B82F6).withValues(alpha: 0.03),
                                  width: 1,
                                ),
                              ),
                            ),
                          );
                        }),
                        // Floating Light Particles
                        ...List.generate(15, (index) {
                          return Positioned(
                            left: (index * 45) % MediaQuery.of(context).size.width.toInt().toDouble(),
                            top: (index * 63) % 500,
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: 2 * math.pi),
                              duration: Duration(seconds: 8 + index),
                              builder: (context, angle, child) {
                                final y = math.sin(angle) * 15;
                                return Transform.translate(
                                  offset: Offset(0, y),
                                  child: Container(
                                    width: 2 + (index % 3),
                                    height: 2 + (index % 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        }),
                        // Content
                        Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            children: [
                              // Animated Icon
                              TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0, end: 1),
                                duration: const Duration(milliseconds: 800),
                                builder: (context, scale, child) {
                                  return Transform.scale(
                                    scale: scale,

                                  );
                                },
                              ),


                              // Title



                              // Animated Underline
                              Container(
                                width: 100 + (glowValue * 40),
                                height: 3,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                                  ),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(height: 28),

                              // Description
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: const Text(
                                  'NextEra Infotechis a global technology company focused on helping organizations harness the full potential of AI, automation, and data intelligence. We enable businesses to modernize operations, enhance decision-making, and achieve sustainable growth through innovative, scalable, and secure digital solutions. Our goal is simple — to empower enterprises to lead in the era of intelligent transformation.',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Color(0xFF4A5568),
                                    height: 1.7,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  textAlign: TextAlign.justify,
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Stats with Icons
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFFF8FAFF),
                                      Colors.white,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: const Color(0xFFE2E8F0),
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _buildPremiumStat('500+', 'Global Clients', Icons.public),
                                    _buildPremiumStat('50+', 'Experts', Icons.people_alt),
                                    _buildPremiumStat('100%', 'Success Rate', Icons.verified),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Feature Grid
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildPremiumFeature(
                                      Icons.auto_awesome,
                                      'AI-Powered',
                                      'Advanced ML Models',
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildPremiumFeature(
                                      Icons.security,
                                      'Secure',
                                      'Bank-Grade Security',
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildPremiumFeature(
                                      Icons.trending_up,
                                      'Scalable',
                                      'Grow with Confidence',
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildPremiumFeature(
                                      Icons.support_agent,
                                      '24/7 Support',
                                      'Always Available',
                                    ),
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
      },
    );
  }

  Widget _buildPremiumStat(String value, String label, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF3B82F6).withValues(alpha: 0.1),
                const Color(0xFF8B5CF6).withValues(alpha: 0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, size: 24, color: const Color(0xFF3B82F6)),
        ),
        const SizedBox(height: 12),
        Text(
          value,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0A2540),
            letterSpacing: -0.5,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: const Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildPremiumFeature(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFF8FAFF),
            Colors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A2540),
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== MISSION & VISION ====================
// ==================== MISSION & VISION SECTION WITH AUTO SCROLLING ====================
class _MissionVisionSection extends StatefulWidget {
  const _MissionVisionSection();

  @override
  State<_MissionVisionSection> createState() => _MissionVisionSectionState();
}

class _MissionVisionSectionState extends State<_MissionVisionSection> {
  late PageController _pageController;
  late Timer _timer;
  int _currentPage = 0;
  final int _totalCards = 2;

  final List<Map<String, dynamic>> cards = [
    {
      'title': 'Mission',
      'icon': Icons.rocket_launch,
      'description': 'Our mission is to revolutionize how businesses operate by building future ready digital ecosystems powered by AI, cloud, and modern engineering. We are committed to delivering reliable, high performance solutions that solve real problems and help enterprises innovate faster than the market.',
      'color': const Color(0xFF3B82F6),
    },
    {
      'title': 'Vision',
      'icon': Icons.visibility,
      'description': 'To become a global technology leader that transforms businesses through innovation, intelligence, and human centric digital experiences. We envision a future where companies of every size leverage cutting edge tech AI, cloud, data, and automation to achieve limitless growth and lasting competitive advantage.',
      'color': const Color(0xFF10B981),
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    _timer = Timer.periodic(const Duration(seconds: 15), (timer) {
      if (_pageController.hasClients && mounted) {
        _currentPage = (_currentPage + 1) % _totalCards;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          SizedBox(
            height: 380,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: cards.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _MissionVisionCard(
                    title: cards[index]['title'],
                    icon: cards[index]['icon'],
                    description: cards[index]['description'],
                    color: cards[index]['color'],
                    isActive: _currentPage == index,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              cards.length,
                  (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: _currentPage == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? const Color(0xFF3B82F6)
                      : const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

        ],
      ),
    );
  }
}

class _MissionVisionCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final String description;
  final Color color;
  final bool isActive;

  const _MissionVisionCard({
    required this.title,
    required this.icon,
    required this.description,
    required this.color,
    required this.isActive,
  });

  @override
  State<_MissionVisionCard> createState() => _MissionVisionCardState();
}

class _MissionVisionCardState extends State<_MissionVisionCard>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1, end: 1.01).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) => _scaleController.reverse(),
      onTapCancel: () => _scaleController.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: widget.isActive
                      ? widget.color
                      : const Color(0xFFE2E8F0),
                  width: widget.isActive ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.isActive
                        ? widget.color.withValues(alpha: 0.15)
                        : Colors.grey.withValues(alpha: 0.05),
                    blurRadius: widget.isActive ? 16 : 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon container
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      widget.icon,
                      color: widget.color,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Title
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: widget.color,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Underline
                  Container(
                    width: 50,
                    height: 2,
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Description
                  Text(
                    widget.description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF4A5568),
                      height: 1.5,
                    ),
                  ),

                  if (widget.isActive) ...[
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: widget.color.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: widget.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Currently Viewing',
                            style: TextStyle(
                              fontSize: 10,
                              color: widget.color,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== FOUNDER SECTION WITH PHOTO ON TOP ====================
class _FounderSection extends StatefulWidget {
  const _FounderSection();

  @override
  State<_FounderSection> createState() => _FounderSectionState();
}

class _FounderSectionState extends State<_FounderSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  int _currentIndex = 0;
  Timer? _timer;
  late PageController _pageController;

  final List<Leader> _leaders = [
    Leader(
      name: 'Mr. Manish Pandey',
      designation: 'Founder & Managing Director (MD)',
      role: 'Founder',
      bio: 'Manish Pandey is the Founder, Managing Director (MD) of NextEra Infotech With 15+ years of experience in financial research and leadership, he previously worked at CapitalVia Global Research, StarIndia Market Research, and Money Maker Research before establishing Infinix Infotech. He holds a Bachelor of Business Administration (BBA) in Business/Commerce and a Master of Business Administration (MBA) in Marketing. Driven by innovation, Manish is passionate about empowering traders and investors with AI-driven algorithmic trading solutions focused on precision, risk management, and scalable growth.',
      icon: Icons.person,
      gradientStart: const Color(0xFF0A2540),
      gradientEnd: const Color(0xFF3B82F6),
    ),
    Leader(
      name: 'Mr. ...... Singh',
      designation: 'Director',
      role: 'Director',
      bio: '...... Singh serves as the Director at NextEra Infotech, bringing exceptional leadership and strategic vision to the organization. With extensive experience in business development and operational excellence, he has been instrumental in driving the company\'s growth trajectory. His expertise in team building and client relations has helped establish NextEra Infotech as a trusted name in the industry. ...... holds advanced degrees in Business Management and is committed to fostering innovation and delivering value to clients through cutting-edge technological solutions.',
      icon: Icons.person_outline,
      gradientStart: const Color(0xFF8B5CF6),
      gradientEnd: const Color(0xFF3B82F6),
    ),
    Leader(
      name: 'Ms. ...... Sharma',
      designation: 'Chief Technology Officer (CTO)',
      role: 'CTO',
      bio: '...... Sharma is the Chief Technology Officer at NextEra Infotech, leading the technological innovation and AI-driven solutions. With over 12 years of experience in software architecture and machine learning, she has successfully delivered numerous cutting-edge projects. ...... holds a Master\'s degree in Computer Science from IIT Delhi and is passionate about building scalable, intelligent systems that transform trading experiences.',
      icon: Icons.person,
      gradientStart: const Color(0xFFEC489A),
      gradientEnd: const Color(0xFF8B5CF6),
    ),
  ];

  // Method to get role badge text
  String _getRoleBadgeText(int index) {
    return _leaders[index].role;
  }

  // Alternative method using switch statement
  String _getRoleBadgeTextWithSwitch(int index) {
    switch(index) {
      case 0:
        return 'Founder';
      case 1:
        return 'Director';
      case 2:
        return 'CTO';
      default:
        return 'Leader';
    }
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _controller.forward();

    _timer = Timer.periodic(const Duration(seconds: 20), (timer) {
      _autoChangeCard();
    });
  }

  void _autoChangeCard() {
    if (_pageController.hasClients) {
      int nextPage = (_currentIndex + 1) % _leaders.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onPageChanged(int index) {
    _controller.reset();
    setState(() {
      _currentIndex = index;
    });
    _controller.forward();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 20), (timer) {
      _autoChangeCard();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Leadership',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A2540),
                    ),
                  ),

                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF3B82F6),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _getRoleBadgeText(_currentIndex), // Using the method
                      // Alternative: _getRoleBadgeTextWithSwitch(_currentIndex)
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF3B82F6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 600,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: _leaders.length,
              itemBuilder: (context, index) {
                return _buildLeaderCard(_leaders[index]);
              },
            ),
          ),
          const SizedBox(height: 16),
          // Indicator Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _leaders.length,
                  (index) => GestureDetector(
                onTap: () {
                  if (_currentIndex != index) {
                    _pageController.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: _currentIndex == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: _currentIndex == index
                        ? const Color(0xFF3B82F6)
                        : const Color(0xFFCBD5E1),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderCard(Leader leader) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF8FAFF), Color(0xFFEFF6FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0A2540).withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              leader.gradientStart,
                              leader.gradientEnd,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF3B82F6).withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: CircleAvatar(
                            radius: 70,
                            backgroundColor: const Color(0xFF0A2540),
                            child: Icon(
                              leader.icon,
                              size: 70,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _fadeAnimation.value,
                          child: Transform.translate(
                            offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        leader.name,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A2540),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _fadeAnimation.value,
                          child: Transform.translate(
                            offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.blue.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: child,
                            ),
                          ),
                        );
                      },
                      child: Text(
                        leader.designation,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Container(
                    width: MediaQuery.of(context).size.width * 0.6 * _fadeAnimation.value,
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _fadeAnimation.value,
                      child: Transform.translate(
                        offset: Offset(0, 30 * (1 - _fadeAnimation.value)),
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    leader.bio,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4A5568),
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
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

class Leader {
  final String name;
  final String designation;
  final String role; // Added role field
  final String bio;
  final IconData icon;
  final Color gradientStart;
  final Color gradientEnd;

  const Leader({
    required this.name,
    required this.designation,
    required this.role,
    required this.bio,
    required this.icon,
    required this.gradientStart,
    required this.gradientEnd,
  });
}
// ==================== STATS SECTION ====================
class _StatsSection extends StatelessWidget {
  const _StatsSection();


  final String address =
      "2nd FLOOR.16K, Sewani Corporate House, Red Course Road, opp. Basketball Complex, near Janjeerwala Square, Indore, Madhya Pradesh 452003";

  Future<void> openMap() async {
    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}",
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication) ) {
      throw 'Could not open map';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Our Impact',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A2540),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 60,
            height: 3,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          // Stats Grid
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _EnhancedStatCard(
                    value: '15+',
                    label: 'Years Experience',
                    icon: Icons.work_history,
                    description: 'Industry leadership since 2009',
                    color: const Color(0xFF3B82F6),
                  ),
                  _EnhancedStatCard(
                    value: '4+',
                    label: 'Years of Growth',
                    icon: Icons.trending_up,
                    description: 'Rapid expansion & innovation',
                    color: const Color(0xFF10B981),
                  ),
                  _EnhancedStatCard(
                    value: '150+',
                    label: 'Successful Projects',
                    icon: Icons.check_circle,
                    description: 'Delivered with excellence',
                    color: const Color(0xFFF59E0B),
                  ),
                  _EnhancedStatCard(
                    value: 'Global',
                    label: 'Location',
                    icon: Icons.public,
                    description: 'Serving worldwide clients',
                    color: const Color(0xFF8B5CF6),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          // Enhanced Location Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFF8FAFF),
                  const Color(0xFFF0F4FF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFFE2E8F0),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3B82F6).withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Our Headquarters',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A2540),
                        ),
                      ),
                      const SizedBox(height: 4),

                      const Text(
                        '2nd FLOOR.16K, Sewani Corporate House,\nRed Course Road, opp. Basketball Complex,\nnear Janjeerwala Square, Indore, MP 452003',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF4A5568),
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 6),

                      //  CLICKABLE GET DIRECTIONS
                      GestureDetector(
                        onTap: openMap,
                        child: Container(

                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.navigation,
                                size: 14,
                                color: Color(0xFF3B82F6),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Get Directions',
                                style: TextStyle(
                                  fontSize:12,
                                  color: Color(0xFF3B82F6),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EnhancedStatCard extends StatefulWidget {
  final String value;
  final String label;
  final IconData icon;
  final String description;
  final Color color;

  const _EnhancedStatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.description,
    required this.color,
  });

  @override
  State<_EnhancedStatCard> createState() => _EnhancedStatCardState();
}

class _EnhancedStatCardState extends State<_EnhancedStatCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 72) / 2,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: widget.color.withValues(alpha: 0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Icon with gradient background
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget.color.withValues(alpha: 0.15),
                      widget.color.withValues(alpha: 0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  widget.icon,
                  color: widget.color,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              // Value
              Text(
                widget.value,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: widget.color,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              // Label
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0A2540),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              // Description
              Text(
                widget.description,
                style: TextStyle(
                  fontSize: 10,
                  color: const Color(0xFF64748B),
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Decorative line
              Container(
                width: 40,
                height: 2,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [widget.color, widget.color.withValues(alpha: 0.3)],
                  ),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== VALUES SECTION ====================
class _ValuesSection extends StatelessWidget {
  const _ValuesSection();

  final List<Map<String, dynamic>> values = const [
    {'icon': Icons.lightbulb, 'title': 'Innovation First', 'desc': 'We challenge limits and build future-ready solutions that help businesses stay ahead.', 'color': Color(0xFF8B5CF6)},
    {'icon': Icons.favorite, 'title': 'Customer Obsessed', 'desc': 'Every decision we make starts with your needs—delivering reliability, quality, and meaningful results.', 'color': Color(0xFFEF4444)},
    {'icon': Icons.security, 'title': 'Integrity & Transparency', 'desc': 'We believe in honest communication, ethical practices, and complete transparency throughout every project.', 'color': Color(0xFF10B981)},
    {'icon': Icons.verified, 'title': 'Excellence in Delivery', 'desc': 'From strategy to execution, we commit to flawless delivery and consistent performance.', 'color': Color(0xFFF59E0B)},
    {'icon': Icons.trending_up, 'title': 'Growth Mindset', 'desc': 'We embrace learning, adapt to change, and thrive on continuous improvement.', 'color': Color(0xFF06B6D4)},
    {'icon': Icons.shield, 'title': 'Security & Responsibility', 'desc': 'Your data, privacy, and business integrity are our top priorities. We build secure, scalable, and trustworthy solutions.', 'color': Color(0xFF6366F1)},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Our Values',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A2540),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 60,
            height: 3,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: values.map((v) => SizedBox(
                  width: (constraints.maxWidth - 32) / 2,
                  child: _ValueCard(
                    icon: v['icon'],
                    title: v['title'],
                    description: v['desc'],
                    color: v['color'],
                  ),
                )).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ValueCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _ValueCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  State<_ValueCard> createState() => _ValueCardState();
}

class _ValueCardState extends State<_ValueCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1, end: 1.02).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: widget.color.withValues(alpha: 0.2), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(widget.icon, color: widget.color, size: 28),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: widget.color,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.description,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF64748B),
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== APPROACH SECTION ====================
class _ApproachSection extends StatelessWidget {
  const _ApproachSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Our Approach',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A2540),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 60,
            height: 3,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          // Main Approach Card
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: const Color(0xFFE2E8F0),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Header Section with Icon
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFF8FAFF),
                        const Color(0xFFF0F4FF),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Text(
                          'How We Work',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0A2540),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Description
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Text(
                        'We combine deep domain expertise with advanced AI capabilities to deliver customized, outcome-focused solutions. From strategy to deployment, our collaborative approach ensures that technology aligns with your business goals.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF4A5568),
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),

                      // Steps Row
                      Row(
                        children: [
                          Expanded(
                            child: _EnhancedApproachStep(
                              number: '01',
                              title: 'STRATEGY',
                              description: 'Analyze & Plan',
                              color: const Color(0xFF3B82F6),
                              icon: Icons.analytics,
                            ),
                          ),
                          Expanded(
                            child: _EnhancedApproachStep(
                              number: '02',
                              title: 'BUILD',
                              description: 'Develop & Test',
                              color: const Color(0xFF8B5CF6),
                              icon: Icons.build,
                            ),
                          ),
                          Expanded(
                            child: _EnhancedApproachStep(
                              number: '03',
                              title: 'SCALE',
                              description: 'Launch & Grow',
                              color: const Color(0xFF10B981),
                              icon: Icons.trending_up,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Divider
                      Container(
                        height: 1,
                        color: const Color(0xFFE2E8F0),
                      ),

                      const SizedBox(height: 20),

                      // Bottom Quote
                      Row(
                        children: [
                          const Icon(
                            Icons.format_quote,
                            size: 20,
                            color: Color(0xFF3B82F6),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Technology aligned with your business goals',
                              style: TextStyle(
                                fontSize: 12,
                                color: const Color(0xFF64748B),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EnhancedApproachStep extends StatelessWidget {
  final String number;
  final String title;
  final String description;
  final Color color;
  final IconData icon;

  const _EnhancedApproachStep({
    required this.number,
    required this.title,
    required this.description,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Icon Circle
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withValues(alpha: 0.15),
                color.withValues(alpha: 0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Center(
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Number Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            number,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Title
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        // Description
        Text(
          description,
          style: TextStyle(
            fontSize: 10,
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}

// ==================== TESTIMONIAL SECTION ====================
class _TestimonialSection extends StatelessWidget {
  const _TestimonialSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: const [Color(0xFFF8FAFF), Color(0xFFEFF6FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            const Icon(Icons.format_quote, size: 40, color: Color(0xFF3B82F6)),
            const SizedBox(height: 16),
            const Text(
              '“NextEra Infotechunderstands both business strategy and technology implementation. Their ability to align development with long-term growth objectives has contributed greatly to our digital transformation journey.”',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF1E293B),
                height: 1.5,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              '— Karan Malhotra, CEO, Nova Systems',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A2540),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== TEAM SECTION ====================


// ==================== TECH STACK SECTION ====================






class SocialSection extends StatelessWidget {
  const SocialSection({super.key});

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        // 🔥 COMPANY NAME
        const Text(
          "NextEra Infotech",
          style: TextStyle(
            fontSize:24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0A2540),
            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 6),

        // 🔹 CONNECT WITH US
        const Text(
          "Connect With Us",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF0A2540),
          ),
        ),

        const SizedBox(height: 12),

        // 🔗 SOCIAL ICONS
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Facebook
            InkWell(
              onTap: () => _openUrl(""),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1877F2).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: FaIcon(
                  FontAwesomeIcons.facebook,
                  color: const Color(0xFF1877F2),
                  size: 18,
                ),
              ),
            ),

            const SizedBox(width: 12),

            // LinkedIn
            InkWell(
              onTap: () => _openUrl(""),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A66C2).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: FaIcon(
                  FontAwesomeIcons.linkedin,
                  color: const Color(0xFF0A66C2),
                  size: 18,
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Instagram
            InkWell(
              onTap: () => _openUrl(""),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFE1306C).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: FaIcon(
                  FontAwesomeIcons.instagram,
                  color: const Color(0xFFE1306C),
                  size: 18,
                ),
              ),
            ),
            const SizedBox(width: 12),
            InkWell(
              onTap: () => _openUrl("https://www.nexterainfotech.com/"),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFE1306C).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.language,
                  color: Color(0xFF3B82F6),
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ==================== CTA SECTION ====================
class _CTASection extends StatefulWidget {
  const _CTASection();

  @override
  State<_CTASection> createState() => _CTASectionState();
}

class _CTASectionState extends State<_CTASection> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.98, end: 1.02).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF0A2540), Color(0xFF1A3A5F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0A2540).withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            const Text(
              'Ready to Transform with AI?',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'Let\'s discuss how NextEra Infotechcan help you build an intelligent, future-ready enterprise.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0A2540),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      elevation: 4,
                    ),
                    child: const Text(
                      'Get Started →',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}