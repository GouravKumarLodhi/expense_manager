
import 'package:flutter/material.dart';

class AlgoTradingPage extends StatefulWidget {
  const AlgoTradingPage({super.key});

  @override
  State<AlgoTradingPage> createState() => _AlgoTradingPageState();
}

class _AlgoTradingPageState extends State<AlgoTradingPage>
    with TickerProviderStateMixin {
  late final AnimationController _headerController;
  late final List<AnimationController> _flipControllers;
  final ScrollController _scrollController = ScrollController();
  bool _isHeaderVisible = true;
  late List<bool> _isFlipped;

  // Card data list
  final List<AlgoCardModel> _cards = [
    AlgoCardModel(
      front: AlgoFrontData(
        title: '🤔 What is Algo Trading?',
        subtitle: 'Definition & Basics',
        icon: Icons.help_outline_rounded,
        color1: Colors.blue,
        color2: Colors.purple,
        content:
        'Algorithmic trading, or algo trading, uses computer programs to automatically execute trades based on predefined rules. It analyzes market data in real time, improves speed and accuracy, reduces human errors, and helps traders capture opportunities efficiently in fast-moving financial markets.',
      ),
      back: AlgoBackData(
        title: 'What is Algo Trading?',
        color1: Colors.blue,
        color2: Colors.purple,
        details: const [
          '• Automated trading using computer algorithms',
          '• Trades executed based on pre-programmed instructions',
          '• Removes human emotions from trading decisions',
          '• Can analyze multiple markets simultaneously',
          '• Executes orders at optimal prices and speed',
        ],
      ),
    ),
    AlgoCardModel(
      front: AlgoFrontData(
        title: '⚙️ How Algo Trading Works',
        subtitle: 'Working Mechanism',
        icon: Icons.settings_rounded,
        color1: Colors.green,
        color2: Colors.teal,
        content:
        'Algo trading works by using programmed rules and strategies to analyze real-time market data. When conditions are met, the system automatically places buy or sell orders. It executes trades instantly without human intervention, improving speed, accuracy, and efficiency in market transactions.',
      ),
      back: AlgoBackData(
        title: 'How Algo Trading Works',
        color1: Colors.green,
        color2: Colors.teal,
        details: const [
          '1. Market Data Analysis: Real-time price & volume analysis',
          '2. Signal Generation: Identifies trading opportunities',
          '3. Risk Check: Verifies position limits and risk parameters',
          '4. Order Execution: Sends orders to exchange',
          '5. Position Monitoring: Tracks open positions continuously',
          '6. Exit Strategy: Closes positions based on rules',
        ],
      ),
    ),
    AlgoCardModel(
      front: AlgoFrontData(
        title: '📊 Types of Strategies',
        subtitle: 'Common Approaches',
        icon: Icons.analytics_rounded,
        color1: Colors.orange,
        color2: Colors.deepOrange,
        content:
        'Algorithmic trading strategies include trend following, where trades follow market direction, and mean reversion, assuming prices return to average levels. Other strategies are arbitrage, exploiting price differences, momentum trading based on strong trends, and market making, which provides liquidity.',
      ),
      back: AlgoBackData(
        title: 'Algo Trading Strategies',
        color1: Colors.orange,
        color2: Colors.deepOrange,
        details: const [
          '• Trend Following: Ride market momentum',
          '• Arbitrage: Profit from price differences',
          '• Mean Reversion: Buy low, sell high',
          '• Market Making: Provide liquidity',
          '• Scalping: Small, frequent profits',
          '• Statistical Arbitrage: Pairs trading',
        ],
      ),
    ),
    AlgoCardModel(
      front: AlgoFrontData(
        title: '💰 How to Profit',
        subtitle: 'Making Money with Algos',
        icon: Icons.trending_up_rounded,
        color1: Colors.purple,
        color2: Colors.pink,
        content:
        'Profit in trading comes from buying assets at lower prices and selling them at higher prices. Traders use strategies, signals, and analysis to find opportunities. Consistent profits require discipline, risk management, proper timing, and avoiding emotional decisions in changing market conditions.',
      ),
      back: AlgoBackData(
        title: 'Profit Generation Methods',
        color1: Colors.purple,
        color2: Colors.pink,
        details: const [
          '• Capture small price movements repeatedly',
          '• Exploit market inefficiencies quickly',
          '• Reduce transaction costs through smart order routing',
          '• 24/7 trading without human limitations',
          '• Backtested strategies with proven edge',
          '• Compound returns through systematic trading',
        ],
      ),
    ),
    AlgoCardModel(
      front: AlgoFrontData(
        title: '✅ Advantages',
        subtitle: 'Why Use Algo Trading?',
        icon: Icons.thumb_up_rounded,
        color1: Colors.green,
        color2: Colors.lightGreen,
        content:
        'Algo trading is used because it executes trades quickly and accurately without human emotions. It follows predefined strategies, analyzes large amounts of data in real time, reduces errors, and helps traders take advantage of market opportunities efficiently in fast-moving conditions.',
      ),
      back: AlgoBackData(
        title: 'Key Advantages',
        color1: Colors.green,
        color2: Colors.lightGreen,
        details: const [
          '⚡ Speed: Executes in milliseconds',
          '🎯 Accuracy: Precise entry/exit points',
          '😌 No Emotions: Follows rules strictly',
          '📈 Backtesting: Test strategies historically',
          '💰 Lower Costs: Reduced slippage',
          '🔄 Diversification: Multiple strategies',
          '📊 Consistency: Same rules every time',
        ],
      ),
    ),
    AlgoCardModel(
      front: AlgoFrontData(
        title: '🖥️ Technical Requirements',
        subtitle: 'What You Need',
        icon: Icons.computer_rounded,
        color1: Colors.blue,
        color2: Colors.indigo,
        content:
        'Algorithmic trading requires a reliable computer, stable internet connection, and access to real-time market data. Basic programming knowledge, trading platforms, and APIs are needed. Backtesting tools and proper risk management systems are also important for efficient and secure trading.',
      ),
      back: AlgoBackData(
        title: 'Requirements Checklist',
        color1: Colors.blue,
        color2: Colors.indigo,
        details: const [
          '• Programming knowledge (Python, C++, etc.)',
          '• Reliable market data feed',
          '• Broker with API access',
          '• Low-latency internet connection',
          '• Powerful computer/VPS',
          '• Backtesting software',
          '• Risk management system',
        ],
      ),
    ),
    AlgoCardModel(
      front: AlgoFrontData(
        title: '🚀 Getting Started',
        subtitle: "Beginner's Guide",
        icon: Icons.start_rounded,
        color1: Colors.teal,
        color2: Colors.cyan,
        content:
        'Getting started with algorithmic trading involves learning basic trading concepts and programming skills. Choose a strategy, test it using historical data, and connect it to a trading platform using APIs. Start with small capital, monitor performance, and gradually improve your strategy based on results',
      ),
      back: AlgoBackData(
        title: 'Step-by-Step Guide',
        color1: Colors.teal,
        color2: Colors.cyan,
        details: const [
          '1. Learn trading basics & programming',
          '2. Study market microstructure',
          '3. Start with paper trading',
          '4. Develop & backtest simple strategies',
          '5. Start with small capital',
          '6. Monitor & optimize performance',
          '7. Gradually scale up',
        ],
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

    _flipControllers = List.generate(
      _cards.length,
          (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      ),
    );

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
                _buildIntroCard(),
                const SizedBox(height: 24.0),
                _buildSectionTitle('📚 Algorithmic Trading A to Z', Icons.menu_book_rounded),
                const SizedBox(height: 12.0),

                // Generate all cards from data list
                ..._cards.asMap().entries.map((entry) {
                  final index = entry.key;
                  final card = entry.value;
                  return _buildFlipCard(
                    index: index,
                    frontChild: _buildFrontCard(
                      index: index,
                      data: card.front,
                    ),
                    backChild: _buildBackCard(
                      data: card.back,
                    ),
                  );
                }).toList(),

                const SizedBox(height: 30.0),
                _buildSummaryCard(),
                const SizedBox(height: 30.0),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // Header remains unchanged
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
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome_rounded, size: 14, color: Colors.blue),
                    const SizedBox(width: 6),
                    const Text(
                      'COMPLETE GUIDE',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 13,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12.0),
              const Text(
                'Algorithmic Trading\nA to Z Guide',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Everything you need to know about automated trading - from basics to advanced concepts',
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

  Widget _buildIntroCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade50, Colors.purple.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome to Algo Trading!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap on any card to flip and learn more about algorithmic trading. Each card covers a different aspect of algo trading.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.touch_app_rounded,
              color: Colors.blue,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Icon(icon, color: Colors.blue, size: 22.0),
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
        padding: const EdgeInsets.only(bottom: 16.0),
        child: AnimatedBuilder(
          animation: _flipControllers[index],
          builder: (context, child) {
            final flipProgress = _flipControllers[index].value;
            final isFront = flipProgress < 0.5;

            return SizedBox(
              height: 240,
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

  Widget _buildFrontCard({
    required int index,
    required AlgoFrontData data,
  }) {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with gradient
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [data.color1, data.color2],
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
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(data.icon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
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
                      Text(
                        data.subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.touch_app_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: Padding(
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
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Tap to learn more →',
                        style: TextStyle(
                          fontSize: 12,
                          color: data.color1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackCard({
    required AlgoBackData data,
  }) {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 8,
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
                colors: [data.color1, data.color2],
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
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(Icons.info_rounded, color: Colors.white, size: 16),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    data.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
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
                  Expanded(
                    child: ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: data.details.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 6),
                      itemBuilder: (context, index) {
                        return Text(
                          data.details[index],
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade800,
                            height: 1.3,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 4),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.touch_app_rounded, size: 12, color: data.color1),
                          const SizedBox(width: 4),
                          Text(
                            'Tap to flip back',
                            style: TextStyle(
                              fontSize: 10,
                              color: data.color1,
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

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A237E), Color(0xFF0D47A1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 24),
              SizedBox(width: 10),
              Text(
                'Key Takeaways',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Algorithmic trading is revolutionizing finance by combining technology with trading strategies. Start small, learn continuously, and always manage your risks.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSummaryItem('Speed', 'Milliseconds', Icons.speed_rounded),
              _buildSummaryItem('Accuracy', '99.9%', Icons.gps_fixed_rounded),
              _buildSummaryItem('24/7', 'Trading', Icons.access_time_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

// Data models
class AlgoCardModel {
  final AlgoFrontData front;
  final AlgoBackData back;

  AlgoCardModel({required this.front, required this.back});
}

class AlgoFrontData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color1;
  final Color color2;
  final String content;

  AlgoFrontData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color1,
    required this.color2,
    required this.content,
  });
}

class AlgoBackData {
  final String title;
  final Color color1;
  final Color color2;
  final List<String> details;

  AlgoBackData({
    required this.title,
    required this.color1,
    required this.color2,
    required this.details,
  });
}