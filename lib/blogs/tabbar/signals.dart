import 'package:flutter/material.dart';

class SignalsPage extends StatefulWidget {
  const SignalsPage({super.key});

  @override
  State<SignalsPage> createState() => _SignalsPageState();
}

class _SignalsPageState extends State<SignalsPage> with TickerProviderStateMixin {
  late final AnimationController _headerController;
  late final List<AnimationController> _flipControllers;
  final ScrollController _scrollController = ScrollController();
  bool _isHeaderVisible = true;

  late List<bool> _isFlipped;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _flipControllers = List.generate(10, (index) => AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    ));

    _isFlipped = List.generate(10, (index) => false);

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
                _buildMarketStats(),
                const SizedBox(height: 24.0),
                _buildSectionTitle("📊 Trading Signals Guide", Icons.analytics_rounded),
                const SizedBox(height: 12.0),

                // What are Signals?
                _buildFlipCard(
                  index: 0,
                  frontChild: _buildSignalCardFront(
                    index: 0,
                    title: "📶 What are Signals?",
                    subtitle: "Definition & Basics",
                    icon: Icons.signal_cellular_alt_rounded,
                    color1: Colors.blue,
                    color2: Colors.purple,
                    content: "Trading signals are suggestions that tell traders when to buy or sell an asset. They are based on technical indicators, market data, or algorithms. A signal usually includes entry price, target, and stop-loss. These signals help in decision-making, but they are not always accurate, so risk management is important."
                  ),
                  backChild: _buildSignalCardBack(
                    title: "What are Signals?",
                    color1: Colors.blue,
                    color2: Colors.purple,
                    details: const [
                      "📌 Definition: Automated trading alerts based on technical analysis",
                      "🎯 Purpose: Tell you WHEN to enter or exit trades",
                      "⏱️ Timeframes: 1min, 5min, 15min, 1H, 4H, Daily, Weekly",
                      "📊 Sources: Technical indicators, Chart patterns, News events",
                      "🔄 Types: Buy signals, Sell signals, Exit signals, Stop loss",
                    ],
                  ),
                ),

                // How Signals Work
                _buildFlipCard(
                  index: 1,
                  frontChild: _buildSignalCardFront(
                    index: 1,
                    title: "⚙️ How Signals Work",
                    subtitle: "Working Mechanism",
                    icon: Icons.settings_rounded,
                    color1: Colors.green,
                    color2: Colors.teal,
                    content: "Trading signals work by analyzing market data using indicators, patterns, or algorithms. When specific conditions are met, such as price movements or indicator levels, a buy or sell signal is generated. These signals guide traders on entry, exit, target, and stop-loss, helping them make informed trading decisions efficiently.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "How Signals Work",
                    color1: Colors.green,
                    color2: Colors.teal,
                    details: const [
                      "1️⃣ Data Collection: Real-time price, volume, order book data",
                      "2️⃣ Analysis: Technical indicators calculate values (RSI, MACD, etc.)",
                      "3️⃣ Condition Check: Compares current values with strategy rules",
                      "4️⃣ Signal Generation: Creates alert when all conditions satisfied",
                      "5️⃣ Delivery: Sends notification via app, SMS, email, or Telegram",
                    ],
                  ),
                ),

                // Types of Signals
                _buildFlipCard(
                  index: 2,
                  frontChild: _buildSignalCardFront(
                    index: 2,
                    title: "📈 Types of Signals",
                    subtitle: "Signal Categories",
                    icon: Icons.category_rounded,
                    color1: Colors.orange,
                    color2: Colors.deepOrange,
                    content: "Trading signals are three main types: technical, fundamental, and algorithmic. Technical signals use indicators like RSI and moving averages. Fundamental signals rely on news and financial data. Algorithmic signals are generated automatically using rules and real-time market data to suggest buy or sell actions.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Signal Types",
                    color1: Colors.orange,
                    color2: Colors.deepOrange,
                    details: const [
                      "📊 Trend Following: Moving average crossovers, MACD signals",
                      "🔄 Mean Reversion: RSI oversold/overbought, Bollinger bounces",
                      "⚡ Breakout Signals: Support/resistance breaks with volume",
                      "📈 Divergence Signals: Price vs RSI/MACD divergence",
                      "📰 News-Based: Earnings, economic data, corporate actions",
                    ],
                  ),
                ),

                // Popular Indicators
                _buildFlipCard(
                  index: 3,
                  frontChild: _buildSignalCardFront(
                    index: 3,
                    title: "📊 Popular Indicators",
                    subtitle: "Signal Generation Tools",
                    icon: Icons.show_chart_rounded,
                    color1: Colors.purple,
                    color2: Colors.pink,
                    content: "Popular trading indicators include Moving Averages, RSI, MACD, Bollinger Bands, and Stochastic Oscillator. These tools help traders analyze trends, momentum, and volatility. They assist in identifying entry and exit points, overbought or oversold conditions, and possible trend reversals.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Indicator Guide",
                    color1: Colors.purple,
                    color2: Colors.pink,
                    details: const [
                      "📈 RSI (14): Above 70 = Overbought (Sell), Below 30 = Oversold (Buy)",
                      "📊 MACD: Line crosses above signal = Buy, Below = Sell",
                      "📉 Bollinger Bands: Touch lower band = Buy, Upper band = Sell",
                      "📈 Moving Averages: Golden cross (50 above 200) = Buy",
                      "📊 Volume: 1.5x average volume = Strong signal confirmation",
                    ],
                  ),
                ),

                // Signal Advantages
                _buildFlipCard(
                  index: 4,
                  frontChild: _buildSignalCardFront(
                    index: 4,
                    title: "✅ Signal Advantages",
                    subtitle: "Why Use Signals",
                    icon: Icons.thumb_up_rounded,
                    color1: Colors.green,
                    color2: Colors.lightGreen,
                    content: "Trading signals offer several advantages. They simplify decision-making by providing clear buy or sell suggestions. Signals save time by analyzing market data automatically. They help beginners trade with guidance and support risk management through defined stop-loss and target levels, improving overall trading discipline and efficiency.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Key Advantages",
                    color1: Colors.green,
                    color2: Colors.lightGreen,
                    details: const [
                      "🎯 Clear Entry/Exit: No confusion about trade levels",
                      "😌 No Emotions: Removes fear and greed from decisions",
                      "⏱️ Saves Time: No need to stare at charts all day",
                      "📊 Backtested: Signals based on proven historical data",
                      "📈 Consistency: Same rules applied every time",
                      "🔄 24/7 Scanning: Never miss trading opportunities",
                    ],
                  ),
                ),

                // Signal Accuracy
                _buildFlipCard(
                  index: 5,
                  frontChild: _buildSignalCardFront(
                    index: 5,
                    title: "🎯 Signal Accuracy",
                    subtitle: "Reliability Factors",
                    icon: Icons.verified_rounded,
                    color1: Colors.indigo,
                    color2: Colors.blue,
                    content: "Trading signal accuracy measures how often signals correctly predict price movements. No signal is fully reliable due to market uncertainty. Accuracy depends on strategy and conditions, often ranging between 60–80%. Using stop-loss and risk management is essential to protect against incorrect signals and losses..",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Accuracy Guide",
                    color1: Colors.indigo,
                    color2: Colors.blue,
                    details: const [
                      "📊 Win Rate: 55-70% is good for profitable trading",
                      "📈 Risk-Reward: Minimum 1:2 (risk 100, target 300)",
                      "💰 Profit Factor: >1.5 means strategy is profitable",
                      "⏱️ Timeframe: Higher timeframes = More reliable signals",
                      "📊 Volume Confirmation: High volume = Strong signals",
                      "🎯 Multiple Confirmations: 2+ indicators agreeing = Better",
                    ],
                  ),
                ),

                // Using Signals Effectively
                _buildFlipCard(
                  index: 6,
                  frontChild: _buildSignalCardFront(
                    index: 6,
                    title: "💡 Using Signals",
                    subtitle: "Best Practices",
                    icon: Icons.tips_and_updates_rounded,
                    color1: Colors.amber,
                    color2: Colors.orange,
                    content: "Using trading signals involves following clear buy or sell suggestions based on market analysis. Traders enter at the given price, set a stop-loss to manage risk, and exit at the target. Signals help simplify decisions, but should be combined with personal analysis and proper risk management.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Signal Usage Tips",
                    color1: Colors.amber,
                    color2: Colors.orange,
                    details: const [
                      "📊 Check higher timeframe trend first",
                      "📈 Confirm signals with volume analysis",
                      "🛑 Always use stop-loss as given",
                      "⏰ Enter within 1-2 candles of signal",
                      "📝 Maintain signal journal to track performance",
                      "🎯 Don't chase price - wait for pullback",
                    ],
                  ),
                ),

                // Risk Management
                _buildFlipCard(
                  index: 7,
                  frontChild: _buildSignalCardFront(
                    index: 7,
                    title: "🛡️ Risk Management",
                    subtitle: "Protect Capital",
                    icon: Icons.shield_rounded,
                    color1: Colors.red,
                    color2: Colors.orange,
                    content: "Risk management in trading means controlling potential losses to protect your capital. It involves setting stop-loss levels, limiting position size, and avoiding overtrading. Traders typically risk only a small percentage per trade. Effective risk management ensures long-term survival, reduces emotional decisions, and maintains consistent trading performance.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Risk Rules",
                    color1: Colors.red,
                    color2: Colors.orange,
                    details: const [
                      "💰 Risk 1-2% per trade maximum",
                      "🛑 Stop-loss is mandatory - never trade without it",
                      "📊 Maximum 3-5 positions at once",
                      "📉 Daily loss limit: Stop after 3% loss",
                      "⏸️ Skip signals during major news events",
                      "📈 Trail stop-loss on winning trades",
                    ],
                  ),
                ),

                // Signal Metrics
                _buildFlipCard(
                  index: 8,
                  frontChild: _buildSignalCardFront(
                    index: 8,
                    title: "📊 Signal Metrics",
                    subtitle: "Measure Performance",
                    icon: Icons.analytics_rounded,
                    color1: Colors.brown,
                    color2: Colors.grey,
                    content: "Signal metrics are used to evaluate the performance and reliability of trading signals. Common metrics include accuracy rate, win rate, risk-reward ratio, drawdown, and profit factor. These metrics help traders assess how effective a signal is and whether it can generate consistent profits over time.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Performance Metrics",
                    color1: Colors.brown,
                    color2: Colors.grey,
                    details: const [
                      "📈 Win Rate: (Winning trades / Total trades) × 100",
                      "💰 Risk-Reward: Average profit / Average loss",
                      "📊 Profit Factor: Gross profit / Gross loss",
                      "📉 Max Drawdown: Largest peak to trough decline",
                      "🎯 Sharpe Ratio: Risk-adjusted returns (>1 is good)",
                      "📝 Expectancy: (Win% × Avg Win) - (Loss% × Avg Loss)",
                    ],
                  ),
                ),

                // Common Mistakes
                _buildFlipCard(
                  index: 9,
                  frontChild: _buildSignalCardFront(
                    index: 9,
                    title: "⚠️ Common Mistakes",
                    subtitle: "What to Avoid",
                    icon: Icons.error_rounded,
                    color1: Colors.pink,
                    color2: Colors.red,
                    content: "Common mistakes in using trading signals include blindly following signals without analysis, ignoring stop-loss, overtrading, and risking too much capital on a single trade. Traders also rely on low-quality or fake signals and lack proper risk management, which can lead to consistent losses instead of profits.",
                  ),
                  backChild: _buildSignalCardBack(
                    title: "Mistakes to Avoid",
                    color1: Colors.pink,
                    color2: Colors.red,
                    details: const [
                      "❌ Blindly following every signal without analysis",
                      "❌ Not using stop-loss or moving it wider",
                      "❌ Overtrading - taking too many signals",
                      "❌ Poor execution - entering too late",
                      "❌ No trade journal - not tracking performance",
                      "❌ Switching signal providers too often",
                    ],
                  ),
                ),

                const SizedBox(height: 24.0),
                _buildTipsCard(),
                const SizedBox(height: 30.0),
              ]),
            ),
          ),
        ],
      ),
    );
  }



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
                    Icon(Icons.analytics_rounded, size: 14, color: Colors.blue),
                    const SizedBox(width: 6),
                    const Text(
                      "COMPLETE GUIDE",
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
                "Trading Signals\nMaster Guide",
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
                "Learn everything about trading signals - from basics to pro strategies",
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

  Widget _buildMarketStats() {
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
          _buildStatItem("10", "Topics", Icons.menu_book_rounded, Colors.blue),
          _buildStatItem("Flip", "Cards", Icons.touch_app_rounded, Colors.green),
          _buildStatItem("Learn", "& Earn", Icons.trending_up_rounded, Colors.purple),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 22.0),
        ),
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

  Widget _buildSignalCardFront({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color1,
    required Color color2,
    required String content,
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
                colors: [color1, color2],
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
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
                  Expanded(
                    child: Text(
                      content,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade800,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: color1.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "Tap to learn more",
                              style: TextStyle(
                                fontSize: 11,
                                color: color1,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.arrow_forward_rounded, size: 12, color: color1),
                          ],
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

  Widget _buildSignalCardBack({
    required String title,
    required Color color1,
    required Color color2,
    required List<String> details,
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
                colors: [color1, color2],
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
                    title,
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
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: details.map((detail) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 6.0),
                            child: Text(
                              detail,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade800,
                                height: 1.3,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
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
                          Icon(Icons.touch_app_rounded, size: 12, color: color1),
                          const SizedBox(width: 4),
                          Text(
                            "Tap to flip back",
                            style: TextStyle(
                              fontSize: 10,
                              color: color1,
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

  Widget _buildTipsCard() {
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
              Icon(Icons.tips_and_updates_rounded, color: Colors.white, size: 24),
              SizedBox(width: 10),
              Text(
                "Pro Trading Tips",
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
            "Remember: No signal is 100% accurate. Always use proper risk management and combine signals with your own analysis for best results.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildTipChip("Start Small", Icons.start_rounded),
              _buildTipChip("Use Stop Loss", Icons.shield_rounded),
              _buildTipChip("Keep Journal", Icons.book_rounded),
              _buildTipChip("Be Patient", Icons.timer_rounded),
              _buildTipChip("Stay Consistent", Icons.repeat_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTipChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}