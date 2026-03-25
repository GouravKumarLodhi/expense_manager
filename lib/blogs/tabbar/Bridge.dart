import 'package:flutter/material.dart';

class BridgePage extends StatefulWidget {
  const BridgePage({super.key});

  @override
  State<BridgePage> createState() => _BridgePageState();
}

class _BridgePageState extends State<BridgePage> with TickerProviderStateMixin {
  late final AnimationController _headerController;
  late final List<AnimationController> _flipControllers;
  final ScrollController _scrollController = ScrollController();
  bool _isHeaderVisible = true;

  late List<bool> _isFlipped;
  late List<double> _frontHeights;
  late List<double> _backHeights;
  late List<GlobalKey> _frontKeys;
  late List<GlobalKey> _backKeys;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _flipControllers = List.generate(12, (index) => AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    ));

    _isFlipped = List.generate(12, (index) => false);
    _frontHeights = List.filled(12, 0.0);
    _backHeights = List.filled(12, 0.0);
    _frontKeys = List.generate(12, (_) => GlobalKey());
    _backKeys = List.generate(12, (_) => GlobalKey());

    _scrollController.addListener(_onScroll);

    // Measure heights after first layout
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureHeights();
    });
  }

  void _measureHeights() {
    for (int i = 0; i < 12; i++) {
      final frontBox = _frontKeys[i].currentContext?.findRenderObject() as RenderBox?;
      final backBox = _backKeys[i].currentContext?.findRenderObject() as RenderBox?;
      if (frontBox != null && backBox != null) {
        setState(() {
          _frontHeights[i] = frontBox.size.height;
          _backHeights[i] = backBox.size.height;
        });
      }
    }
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
                _buildSectionTitle("🌉 API Bridge Complete Guide", Icons.rounded_corner),
                const SizedBox(height: 12.0),

                // What is API Bridge?
                _buildFlipCard(
                  index: 0,
                  frontChild: _buildBridgeCardFront(
                    index: 0,
                    title: "🌉 What is API Bridge?",
                    subtitle: "Definition & Basics",
                    icon: Icons.rounded_corner,
                    color1: Colors.blue,
                    color2: Colors.purple,
                    content: "An API bridge is a system that connects trading software or algorithms with a broker’s platform. It enables automatic communication, allowing real-time data exchange and trade execution. In algo trading, it helps send buy or sell orders directly from the strategy to the market without manual intervention",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 0,
                    title: "API Bridge Explained",
                    color1: Colors.blue,
                    color2: Colors.purple,
                    details: const [
                      "📌 Definition: Software that connects trading algorithms to broker platforms",
                      "🔌 Purpose: Enables automatic order placement without manual intervention",
                      "⚡ Speed: Executes trades in milliseconds vs manual seconds/minutes",
                      "🔄 Two-Way Communication: Sends orders & receives real-time data",
                      "🎯 Accuracy: Eliminates manual entry errors completely",
                    ],
                  ),
                ),

                // How API Bridge Works
                _buildFlipCard(
                  index: 1,
                  frontChild: _buildBridgeCardFront(
                    index: 1,
                    title: "⚙️ How API Bridge Works",
                    subtitle: "Working Mechanism",
                    icon: Icons.settings_rounded,
                    color1: Colors.green,
                    color2: Colors.teal,
                    content: "An API bridge works by connecting a trading algorithm or software with a broker’s trading platform. The algorithm generates buy or sell signals based on predefined rules. These signals are sent through the API to the broker, which executes orders in real time. It also fetches market data, order status, and updates back to the system automatically",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 1,
                    title: "Bridge Working Process",
                    color1: Colors.green,
                    color2: Colors.teal,
                    details: const [
                      "1️⃣ Algorithm generates trading signal",
                      "2️⃣ Bridge converts signal to API request format",
                      "3️⃣ Request sent via secure HTTPS/WebSocket",
                      "4️⃣ Broker server authenticates and validates",
                      "5️⃣ Order placed in exchange",
                      "6️⃣ Confirmation sent back through bridge",
                      "7️⃣ Algorithm receives order status update",
                    ],
                  ),
                ),

                // Types of API Bridges
                _buildFlipCard(
                  index: 2,
                  frontChild: _buildBridgeCardFront(
                    index: 2,
                    title: "📊 Types of Bridges",
                    subtitle: "Different Solutions",
                    icon: Icons.category_rounded,
                    color1: Colors.orange,
                    color2: Colors.deepOrange,
                    content: "Types of API bridges include REST API bridges, which use HTTP requests for communication; WebSocket bridges, providing real-time data streaming; and FIX protocol bridges, used for high-speed institutional trading. Broker-specific bridges and third-party bridges also exist, helping connect trading software with multiple platforms efficiently",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 2,
                    title: "Bridge Types",
                    color1: Colors.orange,
                    color2: Colors.deepOrange,
                    details: const [
                      "🔌 Direct Broker API: Built by broker for their platform",
                      "🌐 Third-Party Bridges: MetaTrader bridges, TradingView connectors",
                      "💻 Custom Built: Programmed specifically for your strategy",
                      "📱 Mobile Bridges: Connect apps to broker APIs",
                      "⚡ HFT Bridges: Ultra-low latency for high-frequency trading",
                    ],
                  ),
                ),

                // Indian Brokers with API
                _buildFlipCard(
                  index: 3,
                  frontChild: _buildBridgeCardFront(
                    index: 3,
                    title: "🇮🇳 Indian Brokers API",
                    subtitle: "Top Brokers List",
                    icon: Icons.account_balance_rounded,
                    color1: Colors.purple,
                    color2: Colors.pink,
                    content: "In India, popular brokers offering APIs for algo trading include Zerodha (Kite Connect), Angel One (SmartAPI), Upstox API, Dhan (DhanHQ), and Fyers API. These platforms provide real-time market data, order execution, and integration support, helping traders build automated trading systems efficiently and reliably across stock and derivatives markets",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 3,
                    title: "Indian Brokers API Guide",
                    color1: Colors.purple,
                    color2: Colors.pink,
                    details: const [
                      "📈 ZERODHA (Kite Connect):",
                      "  • Most popular algo trading API in India",
                      "  • Free for first 1 lakh orders/month",
                      "  • REST API & WebSocket support",
                      "  • Documentation: Excellent",
                      "",
                      "📊 ANGEL ONE (SmartAPI):",
                      "  • Free API access for all customers",
                      "  • REST API with OAuth 2.0",
                      "  • Good for beginners",
                      "  • Rate limits: 50 requests/second",
                      "",
                      "📈 UPSTOX (Upstox API):",
                      "  • Free for all customers",
                      "  • WebSocket for live data",
                      "  • Simple REST API",
                      "  • Good documentation",
                      "",
                      "📊 ICICI DIRECT:",
                      "  • Premium API service",
                      "  • Charges apply",
                      "  • Institutional grade",
                      "  • High reliability",
                      "",
                      "📈 HDFC SECURITIES:",
                      "  • API access for premium clients",
                      "  • Good for large volumes",
                      "  • Stable platform",
                      "",
                      "📊 5PAISA:",
                      "  • Free API access",
                      "  • Beginner friendly",
                      "  • Limited features",
                      "",
                      "📈 SHAREKHAN:",
                      "  • API available",
                      "  • Moderate pricing",
                      "  • Decent support",
                    ],
                  ),
                ),

                // API Bridge Advantages
                _buildFlipCard(
                  index: 5,
                  frontChild: _buildBridgeCardFront(
                    index: 5,
                    title: "✅ Bridge Advantages",
                    subtitle: "Why Use API Bridge",
                    icon: Icons.thumb_up_rounded,
                    color1: Colors.green,
                    color2: Colors.lightGreen,
                    content: "API bridge advantages include fast and automatic trade execution without manual intervention. It ensures real-time data flow, reduces human errors, and improves accuracy. Bridges allow seamless integration between trading software and broker platforms, support multiple strategies, and enhance efficiency, making trading faster, more reliable, and scalable",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 5,
                    title: "Key Benefits",
                    color1: Colors.green,
                    color2: Colors.lightGreen,
                    details: const [
                      "⚡ Ultra-Fast Execution: Milliseconds vs manual seconds",
                      "🤖 Fully Automated: No human intervention needed",
                      "📊 Real-Time Data: Live prices, order book, trades",
                      "🎯 Accuracy: Zero manual entry errors",
                      "🔄 Multiple Orders: Place 100s of orders instantly",
                      "📈 Backtesting: Test with historical data",
                      "💰 Lower Costs: Reduced brokerage with better execution",
                      "🔌 Multiple Platforms: Connect to any trading software",
                    ],
                  ),
                ),

                // Technical Requirements
                _buildFlipCard(
                  index: 6,
                  frontChild: _buildBridgeCardFront(
                    index: 6,
                    title: "🖥️ Technical Requirements",
                    subtitle: "What You Need",
                    icon: Icons.computer_rounded,
                    color1: Colors.blue,
                    color2: Colors.indigo,
                    content: "API bridge technical requirements include a reliable computer system, stable high-speed internet connection, and access to broker APIs. Basic programming knowledge is needed for integration. Secure authentication, real-time data access, and proper error handling systems are essential to ensure smooth and efficient trading operations",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 6,
                    title: "Requirements Checklist",
                    color1: Colors.blue,
                    color2: Colors.indigo,
                    details: const [
                      "💻 Programming Knowledge: Python/JavaScript/C++",
                      "🔌 Broker Account: With API access enabled",
                      "📊 API Keys: Access token, Secret key, User ID",
                      "🌐 Stable Internet: 50Mbps+ connection",
                      "⚡ VPS Server: 24/7 uptime recommended",
                      "📈 Data Feed: Real-time market data subscription",
                      "🛡️ Security: SSL certificates, Encryption",
                      "📝 Documentation: Broker API guides",
                    ],
                  ),
                ),

                // Popular Bridge Software
                _buildFlipCard(
                  index: 7,
                  frontChild: _buildBridgeCardFront(
                    index: 7,
                    title: "🔌 Popular Bridge Software",
                    subtitle: "Ready Solutions",
                    icon: Icons.apps_rounded,
                    color1: Colors.orange,
                    color2: Colors.amber,
                    content: "Popular API bridge software includes TradingView Bridge, MetaTrader (MT4/MT5), Amibroker Bridge, AlgoTrading Bridge, and SASO Connector. These tools connect trading platforms with broker APIs, enabling automated trade execution, real-time data exchange, and strategy integration, making algorithmic trading faster, efficient, and more reliable",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 7,
                    title: "Bridge Software List",
                    color1: Colors.orange,
                    color2: Colors.amber,
                    details: const [
                      "📊 MetaTrader Bridge: Connect MT4/MT5 to Indian brokers",
                      "🌐 TradingView Webhooks: Send signals to brokers",
                      "🔧 AlgoTrader: Professional algo trading platform",
                      "⚡ QuantConnect: Cloud-based algo trading",
                      "📈 Tradetron: Strategy builder with broker connect",
                      "💻 Python Libraries:",
                      "  • kiteconnect (Zerodha)",
                      "  • smartapi-python (Angel)",
                      "  • upstox-python (Upstox)",
                    ],
                  ),
                ),

                // API Bridge Costs
                _buildFlipCard(
                  index: 8,
                  frontChild: _buildBridgeCardFront(
                    index: 8,
                    title: "💰 Bridge Costs",
                    subtitle: "Pricing Structure",
                    icon: Icons.attach_money_rounded,
                    color1: Colors.teal,
                    color2: Colors.green,
                    content: "API bridge costs in India vary depending on features and usage. Basic plans start around ₹400–₹700 per month, while advanced plans can go up to ₹1,500 monthly. Some platforms charge ₹2,000–₹5,000 per month for bridge services. One-time software or setup costs may also apply",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 8,
                    title: "Cost Breakdown",
                    color1: Colors.teal,
                    color2: Colors.green,
                    details: const [
                      "📊 BROKER API FEES:",
                      "  • Zerodha: Free (first 1L orders)",
                      "  • Angel One: Free for customers",
                      "  • Upstox: Free for customers",
                      "  • ICICI Direct: Premium charges",
                      "",
                      "💻 VPS HOSTING: ₹1000-5000/month",
                      "📈 DATA FEED: ₹2000-10000/month",
                      "🔧 SOFTWARE: ₹0-50000 one-time",
                      "⚡ DEVELOPMENT: ₹50000-5Lakhs (if custom)",
                      "🛡️ MAINTENANCE: ₹5000-20000/month",
                    ],
                  ),
                ),

                // Security Considerations
                _buildFlipCard(
                  index: 9,
                  frontChild: _buildBridgeCardFront(
                    index: 9,
                    title: "🛡️ Security Tips",
                    subtitle: "Protect Your API",
                    icon: Icons.security_rounded,
                    color1: Colors.red,
                    color2: Colors.orange,
                    content: "Security tips for API bridge include keeping API keys confidential and never sharing them publicly. Use strong passwords and enable two-factor authentication. Always use secure networks, avoid public Wi-Fi, and regularly monitor account activity. Update software frequently and set trading limits to prevent unauthorized access or unexpected losses",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 9,
                    title: "Security Checklist",
                    color1: Colors.red,
                    color2: Colors.orange,
                    details: const [
                      "🔐 Never share API keys with anyone",
                      "📝 Store keys in encrypted files",
                      "🌐 Use HTTPS/SSL connections only",
                      "🎯 Set IP whitelisting if available",
                      "💰 Set daily trading limits",
                      "📊 Monitor all API activities",
                      "🔄 Rotate API keys regularly",
                      "⚡ Use read-only tokens for testing",
                      "🔒 Enable 2FA on broker account",
                    ],
                  ),
                ),

                // API Bridge Setup Guide
                _buildFlipCard(
                  index: 10,
                  frontChild: _buildBridgeCardFront(
                    index: 10,
                    title: "📝 Setup Guide",
                    subtitle: "Step-by-Step",
                    icon: Icons.settings_applications_rounded,
                    color1: Colors.purple,
                    color2: Colors.deepPurple,
                    content: "To set up an API bridge, first choose a broker API and generate API credentials. Select bridge software and connect it with your trading strategy using webhooks or APIs. Configure order details, test in paper trading mode, and then go live with small capital while monitoring performance",
                  ),
                  backChild: _buildBridgeCardBack(
                    index: 10,
                    title: "Setup Steps",
                    color1: Colors.purple,
                    color2: Colors.deepPurple,
                    details: const [
                      "1️⃣ Open broker account with API access",
                      "2️⃣ Generate API keys from broker dashboard",
                      "3️⃣ Install required libraries (pip install kiteconnect)",
                      "4️⃣ Write basic connection code",
                      "5️⃣ Test with paper trading account",
                      "6️⃣ Implement order placement logic",
                      "7️⃣ Add error handling & logging",
                      "8️⃣ Deploy on VPS for 24/7 trading",
                      "9️⃣ Start with small capital",
                      "🔟 Monitor and optimize",
                    ],
                  ),
                ),

                const SizedBox(height: 24.0),
                buildComparisonGrid(),
                const SizedBox(height: 24.0),
                _buildCodeExample(),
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
                    Icon(Icons.rounded_corner, size: 14, color: Colors.blue),
                    const SizedBox(width: 6),
                    const Text(
                      "API INTEGRATION GUIDE",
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
                "API Bridge &\nBroker Integration",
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
                "Complete guide to connecting your algorithms with brokers through APIs",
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
          _buildStatItem("15+", "Brokers", Icons.account_balance_rounded, Colors.blue),
          _buildStatItem("12", "Topics", Icons.menu_book_rounded, Colors.green),
          _buildStatItem("Connect", "& Trade", Icons.rounded_corner, Colors.purple),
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

            // Use measured heights, fallback to 200 if not yet measured
            final double currentHeight = _isFlipped[index]
                ? (_backHeights[index] > 0 ? _backHeights[index] : 200)
                : (_frontHeights[index] > 0 ? _frontHeights[index] : 200);

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: currentHeight,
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

  Widget _buildBridgeCardFront({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color1,
    required Color color2,
    required String content,
  }) {
    return Container(
      key: _frontKeys[index],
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
                  const SizedBox(height: 4),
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
                              "Tap for details",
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

  Widget _buildBridgeCardBack({
    required int index,
    required String title,
    required Color color1,
    required Color color2,
    required List<String> details,
  }) {
    return Container(
      key: _backKeys[index],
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
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(), // Disable inner scrolling
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: details.map((detail) {
                          if (detail.startsWith("  ")) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 16.0, bottom: 4.0),
                              child: Text(
                                detail,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            );
                          }
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 6.0),
                            child: Text(
                              detail,
                              style: TextStyle(
                                fontSize: 12,
                                color: detail.contains(":") ? Colors.black87 : Colors.grey.shade800,
                                fontWeight: detail.contains(":") ? FontWeight.w600 : FontWeight.normal,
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

  Widget buildComparisonGrid() {
    final List<Map<String, String>> brokers = [
      {"name": "Zerodha"},
      {"name": "Angel One"},
      {"name": "Upstox"},
      {"name": "5Paisa"},
      {"name": "Alice Blue"},
      {"name": "Kotak Securities"},
      {"name": "Motilal Oswal"},
      {"name": "IIFL Securities"},
      {"name": "Sharekhan"},
      {"name": "ICICI Direct"},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade50, Colors.indigo.shade50],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.compare_arrows_rounded,
                  color: Colors.blue, size: 28),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Brokers Providing API",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = constraints.maxWidth > 800 ? 4 : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: brokers.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.5,
                ),
                itemBuilder: (context, index) {
                  final broker = brokers[index];
                  return _buildSmallBrokerCard(broker);
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSmallBrokerCard(Map<String, String> broker) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          broker["name"]!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildCodeExample() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.code_rounded, color: Colors.green),
              SizedBox(width: 8),
              Text(
                "Sample Python Code - Zerodha Kite Connect",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'from kiteconnect import KiteConnect\n\n# Initialize\nkite = KiteConnect(api_key="your_api_key")\n\n# Get access token\ndata = kite.generate_session("request_token", "api_secret")\nkite.set_access_token(data["access_token"])\n\n# Place order\norder_id = kite.place_order(\n    variety="regular",\n    exchange="NSE",\n    tradingsymbol="RELIANCE",\n    transaction_type="BUY",\n    quantity=1,\n    product="CNC",\n    order_type="MARKET"\n)\n\nprint(f"Order placed: {order_id}")',
              style: TextStyle(
                color: Colors.green,
                fontSize: 11,
                fontFamily: 'monospace',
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
          colors: [Color(0xFF004D40), Color(0xFF00695C)],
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
                "API Bridge Pro Tips",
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
            "Start with paper trading API, test thoroughly, implement error handling, and always keep backup connections. Monitor your API usage to avoid rate limits.",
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
              _buildTipChip("Test First", Icons.science_rounded),
              _buildTipChip("Rate Limits", Icons.speed_rounded),
              _buildTipChip("Error Handling", Icons.bug_report_rounded),
              _buildTipChip("Backup Plan", Icons.backup_rounded),
              _buildTipChip("Monitor Logs", Icons.visibility_rounded),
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