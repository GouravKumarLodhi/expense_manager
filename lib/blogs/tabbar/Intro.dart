


import 'package:flutter/material.dart';

class Intro extends StatefulWidget {
  const Intro({super.key});

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> with TickerProviderStateMixin {
  late final AnimationController _headerController;
  late final List<AnimationController> _cardControllers;
  late final List<AnimationController> _flipControllers;
  final ScrollController _scrollController = ScrollController();
  bool _isHeaderVisible = true;
  late List<bool> _isFlipped;

  // Data models for cards
  final List<CardModel> _cards = [
    // Advanced cards (index 0-7)
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'Understanding the Stock Market',
        subtitle: "A Beginner's Guide",
        content:
        'The stock market is essentially a marketplace where shares of publicly held companies are issued, bought, and sold. Stock exchanges like NYSE, NASDAQ, NSE, BSE',
        icon: Icons.auto_graph_rounded,
        gradient: [const Color(0xFF6A11CB), const Color(0xFF2575FC)],
        tags: const ['Beginner', 'Basics', 'Foundation'],
      ),
      back: AdvancedBackData(
        title: 'Understanding the Stock Market',
        details: const [
          '• Stock exchanges like NYSE, NASDAQ, NSE, BSE',
          '• Market participants: Retail investors, institutions, market makers',
          '• Types of orders: Market orders, limit orders, stop-loss',
          '• Market indices: S&P 500, Dow Jones, Nifty 50, Sensex',
          '• Trading hours and settlement cycles',
          '• Bull vs Bear markets explained',
        ],
        gradient: [const Color(0xFF6A11CB), const Color(0xFF2575FC)],
      ),
    ),
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'What is the Stock Market?',
        subtitle: 'The Foundation of Finance',
        content:
        'The stock market refers to the collection of markets and exchanges where regular activities of buying, selling, and issuance of shares of publicly-held companies take place.',
        icon: Icons.account_balance_rounded,
        gradient: [const Color(0xFF00B4DB), const Color(0xFF0083B0)],
        tags: const ['Finance', 'Basics', 'Trading'],
      ),
      back: AdvancedBackData(
        title: 'Stock Market Basics',
        details: const [
          '• Primary Market: Where companies issue new shares through IPOs',
          '• Secondary Market: Where existing shares are traded between investors',
          '• Market Capitalization: Large-cap, Mid-cap, Small-cap stocks',
          '• Key participants: Brokers, Dealers, SEBI/SEC regulators',
          '• Demat accounts and trading accounts explained',
          '• Stock splits and bonus issues',
        ],
        gradient: [const Color(0xFF00B4DB), const Color(0xFF0083B0)],
      ),
    ),
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'Why do Prices Fluctuate?',
        subtitle: 'The Science of Volatility',
        content:
        'Stock prices are determined by supply and demand, influenced by numerous complex factors. Company-specific news, such as earnings reports, new product launches, or management changes, can cause immediate price swings.',
        icon: Icons.waves_rounded,
        gradient: [const Color(0xFFF093FB), const Color(0xFFF5576C)],
        tags: const ['Volatility', 'Analysis', 'Advanced'],
      ),
      back: AdvancedBackData(
        title: 'Price Fluctuation Factors',
        details: const [
          '• Supply and demand dynamics',
          '• Company earnings and financial reports',
          '• Economic indicators: GDP, inflation, employment data',
          '• Market sentiment and investor psychology',
          '• Global events and geopolitical factors',
          '• Industry trends and sector performance',
        ],
        gradient: [const Color(0xFFF093FB), const Color(0xFFF5576C)],
      ),
    ),
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'Strategy & Volume',
        subtitle: 'Market Indicators',
        content:
        'Understanding how volume and trading strategies impact the overall market direction and individual stock prices.',
        icon: Icons.bar_chart_rounded,
        gradient: [const Color(0xFF43E97B), const Color(0xFF38F9D7)],
        tags: const ['Volume', 'Strategy', 'Trading'],
      ),
      back: AdvancedBackData(
        title: 'Volume & Strategy',
        details: const [
          '• High volume confirms price trends',
          '• Low volume indicates weak conviction',
          '• Volume spikes often precede breakouts',
          '• Institutional buying vs Retail selling',
        ],
        gradient: [const Color(0xFF43E97B), const Color(0xFF38F9D7)],
      ),
    ),
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'Global Markets',
        subtitle: 'World Indices Impact',
        content:
        'How international markets like Dow Jones and NASDAQ influence the opening and closing of Indian stock exchanges.',
        icon: Icons.public_rounded,
        gradient: [const Color(0xFFFA709A), const Color(0xFFFEE140)],
        tags: const ['Global', 'Index', 'Macro'],
      ),
      back: AdvancedBackData(
        title: 'Global Impact',
        details: const [
          '• Correlation between US and Indian markets',
          '• Impact of USD/INR exchange rates',
          '• Global interest rate decisions (FED)',
          '• FII and DII investment patterns',
        ],
        gradient: [const Color(0xFFFA709A), const Color(0xFFFEE140)],
      ),
    ),
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'Technical Analysis',
        subtitle: 'Reading Chart Patterns',
        content:
        'Learn the basics of technical analysis, including support, resistance, and common candlestick patterns.',
        icon: Icons.insights_rounded,
        gradient: [const Color(0xFF667EEA), const Color(0xFF764BA2)],
        tags: const ['Technical', 'Charts', 'Patterns'],
      ),
      back: AdvancedBackData(
        title: 'Technical Basics',
        details: const [
          '• Support and Resistance levels',
          '• Moving Averages (50, 200 SMA)',
          '• RSI and MACD indicators',
          '• Bullish vs Bearish engulfing patterns',
        ],
        gradient: [const Color(0xFF667EEA), const Color(0xFF764BA2)],
      ),
    ),
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'Fundamental Analysis',
        subtitle: 'Evaluating Company Health',
        content:
        'Deep dive into financial statements, P/E ratios, and quarterly results to find fundamentally strong stocks.',
        icon: Icons.business_rounded,
        gradient: [const Color(0xFFFAD0C0), const Color(0xFFFFD5FF)],
        tags: const ['Fundamental', 'Ratios', 'Health'],
      ),
      back: AdvancedBackData(
        title: 'Fundamental Basics',
        details: const [
          '• Balance Sheet and P&L analysis',
          '• P/E and P/B Ratios explained',
          '• Dividend Yield and Payout',
          '• Management quality assessment',
        ],
        gradient: [const Color(0xFFFAD0C7), const Color(0xFFFFD1FF)],
      ),
    ),
    CardModel.advanced(
      front: AdvancedFrontData(
        title: 'Risk Management',
        subtitle: 'Protecting Your Capital',
        content:
        'Strategies to minimize losses including stop-loss placement and position sizing for long-term survival.',
        icon: Icons.shield_rounded,
        gradient: [const Color(0xFFFBED960), const Color(0xFFABECD60)],
        tags: const ['Risk', 'Safety', 'Survival'],
      ),
      back: AdvancedBackData(
        title: 'Risk Control',
        details: const [
          '• Always use a Stop-Loss (SL)',
          '• Position sizing: Risk only 1-2% per trade',
          '• Portfolio diversification across sectors',
          '• Hedging with Options/Futures',
        ],
        gradient: [const Color(0xFFFBED96), const Color(0xFFABECD6)],
      ),
    ),
    // Modern list cards (index 8-9)
    CardModel.modernList(
      front: ModernListFrontData(
        title: 'Types of Stock Market',
        items: const [
          'Primary Market: Where IPOs happen.',
          'Secondary Market: Where we trade daily (NSE/BSE).',
          'OTC Market: For smaller, non-listed companies.',
        ],
        icon: Icons.category_rounded,
        color: Colors.orangeAccent,
      ),
      back: ModernListBackData(
        title: 'Market Types Explained',
        details: const [
          '• Primary Market: IPOs, FPOs, Rights Issues',
          '• Secondary Market: Stock exchanges (NSE, BSE, NYSE)',
          '• Third Market: OTC trading between brokers',
          '• Fourth Market: Direct institutional trading',
        ],
        color: Colors.orangeAccent,
      ),
    ),
    CardModel.modernList(
      front: ModernListFrontData(
        title: 'How to Start Investing?',
        items: const [
          'Define your goals and risk appetite.',
          'Open a Demat & Trading Account.',
          'Start small using SIPs.',
          'Research fundamentally strong companies.',
        ],
        icon: Icons.rocket_launch_rounded,
        color: Colors.teal,
      ),
      back: ModernListBackData(
        title: 'Investment Steps',
        details: const [
          '• Step 1: Set financial goals (Short-term vs Long-term)',
          '• Step 2: Choose a reliable broker (Zerodha, Groww, etc.)',
          '• Step 3: Complete KYC and open Demat account',
          '• Step 4: Start with index funds or ETFs for safety',
        ],
        color: Colors.teal,
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    // Controllers based on number of cards
    _cardControllers = List.generate(_cards.length, (index) => AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600 + (index * 100)),
    )..forward());

    _flipControllers = List.generate(_cards.length, (index) => AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    ));

    _isFlipped = List.generate(_cards.length, (index) => false);

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.offset > 100 && _isHeaderVisible) {
      setState(() => _isHeaderVisible = false);
    } else if (_scrollController.offset <= 100 && !_isHeaderVisible) {
      setState(() => _isHeaderVisible = true);
    }
  }

  void _flipCard(int index) {
    setState(() {
      if (_isFlipped[index]) {
        _flipControllers[index].reverse();
      } else {
        _flipControllers[index].forward();
      }
      _isFlipped[index] = !_isFlipped[index];
    });
  }

  @override
  void dispose() {
    _headerController.dispose();
    for (var controller in _cardControllers) {
      controller.dispose();
    }
    for (var controller in _flipControllers) {
      controller.dispose();
    }
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildHeader(),
                const SizedBox(height: 16.0),
                _buildStatsSection(),
                const SizedBox(height: 24.0),
                _buildSectionTitle('Market Insights', Icons.trending_up_rounded),
                const SizedBox(height: 12.0),
                // Cards for indices 0-7 (advanced)
                ..._cards.asMap().entries.map((entry) {
                  final index = entry.key;
                  final card = entry.value;
                  if (index < 8) {
                    return _buildFlipCard(
                      index: index,
                      frontChild: _buildAdvancedCardFront(
                        index: index,
                        data: card.frontData!,
                      ),
                      backChild: _buildAdvancedCardBack(
                        data: card.backData!,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }).toList(),
                const SizedBox(height: 24.0),
                _buildSectionTitle('Quick Guides', Icons.menu_book_rounded),
                const SizedBox(height: 12.0),
                // Cards for indices 8-9 (modern list)
                ..._cards.asMap().entries.map((entry) {
                  final index = entry.key;
                  final card = entry.value;
                  if (index >= 8) {
                    return _buildFlipCard(
                      index: index,
                      frontChild: _buildModernListCardFront(
                        index: index,
                        data: card.modernListFrontData!,
                      ),
                      backChild: _buildModernListCardBack(
                        data: card.modernListBackData!,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }).toList(),
                const SizedBox(height: 30.0),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods (unchanged from original except they now accept data objects)
  Widget _buildHeader() {
    return FadeTransition(
      opacity: _headerController,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, -0.2), end: Offset.zero).animate(
          CurvedAnimation(parent: _headerController, curve: Curves.easeOutQuad),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF6A11CB).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: const Text(
                  'LEARNING PATH',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12.0),
              const Text(
                'Mastering the Market',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Start your journey from basics to advanced strategies',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Container(
      height: 100.0,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem('12', 'Lessons', Icons.menu_book_rounded, Colors.purple),
          _buildStatItem('4.8', 'Rating', Icons.star_rounded, Colors.amber),
          _buildStatItem('2.5h', 'Duration', Icons.timer_rounded, Colors.blue),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 24.0),
        const SizedBox(height: 6.0),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: const Color(0xFF6A11CB).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Icon(icon, color: Colors.black, size: 22.0),
        ),
        const SizedBox(width: 12.0),
        Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildFlipCard({
    required int index,
    required Widget frontChild,
    required Widget backChild,
  }) {
    return GestureDetector(
      onTap: () => _flipCard(index),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: AnimatedBuilder(
          animation: _flipControllers[index],
          builder: (context, child) {
            final flipProgress = _flipControllers[index].value;
            final isFront = flipProgress < 0.5;

            return SizedBox(
              height: isFront ? 240 : 260,
              child: Stack(
                children: [
                  Opacity(
                    opacity: isFront ? 1.0 : 0.0,
                    child: Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(flipProgress * 3.14159),
                      alignment: Alignment.center,
                      child: frontChild,
                    ),
                  ),
                  Opacity(
                    opacity: isFront ? 0.0 : 1.0,
                    child: Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(flipProgress * 3.14159 + 3.14159),
                      alignment: Alignment.center,
                      child: backChild,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAdvancedCardFront({
    required int index,
    required AdvancedFrontData data,
  }) {
    return FadeTransition(
      opacity: _cardControllers[index],
      child: Container(
        height: 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade100,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // Gradient header
            Container(
              height: 90,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: data.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Icon(data.icon, color: Colors.white, size: 26.0),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          data.subtitle,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.content,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey.shade800,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12.0),
                  Row(
                    children: [
                      ...data.tags.map((tag) => Container(
                        margin: const EdgeInsets.only(right: 8.0),
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: Text(
                          tag,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )),
                      const Spacer(),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: data.gradient.first,
                        size: 18,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedCardBack({
    required AdvancedBackData data,
  }) {
    return Container(
      height: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: data.gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20.0),
                topRight: Radius.circular(20.0),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: const Icon(Icons.info_rounded, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    data.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          // Details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Key Points:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      physics: const NeverScrollableScrollPhysics(),
                      children: data.details.map((detail) => Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 6, right: 8),
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                color: data.gradient.first,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                detail,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )).toList(),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.touch_app_rounded, size: 14, color: data.gradient.first),
                          const SizedBox(width: 4),
                          Text(
                            'Tap to flip back',
                            style: TextStyle(
                              fontSize: 12,
                              color: data.gradient.first,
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
        ],
      ),
    );
  }

  Widget _buildModernListCardFront({
    required int index,
    required ModernListFrontData data,
  }) {
    return FadeTransition(
      opacity: _cardControllers[index],
      child: Container(
        height: 240,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: Colors.white,
          border: Border.all(color: data.color.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade100,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: data.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Icon(data.icon, color: Colors.black, size: 24.0),
                ),
                const SizedBox(width: 12.0),
                Text(
                  data.title,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            ...data.items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 3.0, right: 10.0),
                    width: 20.0,
                    height: 20.0,
                    decoration: BoxDecoration(
                      color: data.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    child: Center(
                      child: Text(
                        '${data.items.indexOf(item) + 1}',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: TextStyle(
                        color: Colors.grey.shade800,
                        fontSize: 14,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildModernListCardBack({
    required ModernListBackData data,
  }) {
    return Container(
      height: 240,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: data.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: const Icon(Icons.info_rounded, color: Colors.black, size: 24.0),
              ),
              const SizedBox(width: 12.0),
              Text(
                data.title,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          const Divider(color: Colors.grey, height: 1),
          const SizedBox(height: 12.0),
          Expanded(
            child: ListView(
              physics: const NeverScrollableScrollPhysics(),
              children: data.details.map((detail) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 5, right: 8),
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        detail,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              )).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.touch_app_rounded, size: 14, color: Colors.black),
                  const SizedBox(width: 4),
                  Text(
                    'Tap to flip back',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Data models for cards
class CardModel {
  final AdvancedFrontData? frontData;
  final AdvancedBackData? backData;
  final ModernListFrontData? modernListFrontData;
  final ModernListBackData? modernListBackData;

  CardModel.advanced({
    required AdvancedFrontData front,
    required AdvancedBackData back,
  })  : frontData = front,
        backData = back,
        modernListFrontData = null,
        modernListBackData = null;

  CardModel.modernList({
    required ModernListFrontData front,
    required ModernListBackData back,
  })  : modernListFrontData = front,
        modernListBackData = back,
        frontData = null,
        backData = null;
}

class AdvancedFrontData {
  final String title;
  final String subtitle;
  final String content;
  final IconData icon;
  final List<Color> gradient;
  final List<String> tags;

  AdvancedFrontData({
    required this.title,
    required this.subtitle,
    required this.content,
    required this.icon,
    required this.gradient,
    required this.tags,
  });
}

class AdvancedBackData {
  final String title;
  final List<String> details;
  final List<Color> gradient;

  AdvancedBackData({
    required this.title,
    required this.details,
    required this.gradient,
  });
}

class ModernListFrontData {
  final String title;
  final List<String> items;
  final IconData icon;
  final Color color;

  ModernListFrontData({
    required this.title,
    required this.items,
    required this.icon,
    required this.color,
  });
}

class ModernListBackData {
  final String title;
  final List<String> details;
  final Color color;

  ModernListBackData({
    required this.title,
    required this.details,
    required this.color,
  });
}