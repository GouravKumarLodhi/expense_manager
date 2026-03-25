import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ==================== DATA MODEL ====================
class PatternModel {
  final String name;
  final PatternType type;
  final String shortDesc;
  final String fullDesc;
  final String imagePath;

  PatternModel({
    required this.name,
    required this.type,
    required this.shortDesc,
    required this.fullDesc,
    required this.imagePath,
  });
}

enum PatternType { bullish, bearish, neutral, reversal }

extension PatternTypeExt on PatternType {
  String get name {
    switch (this) {
      case PatternType.bullish:
        return 'Bullish';
      case PatternType.bearish:
        return 'Bearish';
      case PatternType.neutral:
        return 'Neutral';
      case PatternType.reversal:
        return 'Reversal';
    }
  }

  Color get color {
    switch (this) {
      case PatternType.bullish:
        return Colors.green;
      case PatternType.bearish:
        return Colors.red;
      case PatternType.neutral:
        return Colors.grey;
      case PatternType.reversal:
        return Colors.orange;
    }
  }
}

// ==================== PATTERN DATABASE ====================
final List<PatternModel> patterns = [
  PatternModel(
    name: 'Hammer Candlestick Pattern',
    type: PatternType.bullish,
    shortDesc: 'A single candlestick that forms after a downtrend, indicating a potential reversal to the upside.',
    fullDesc: '''
The Hammer candlestick appears at the bottom of a downtrend and signals a potential bullish reversal. It has a small real body at the upper end of the trading range with a long lower wick (at least twice the body length). The upper wick is very short or non‑existent. It shows that sellers pushed prices lower during the session, but buyers stepped in and drove prices back up, closing near the open. The long lower wick represents rejection of lower prices.

Key points:
- Must appear after a clear downtrend.
- The lower wick should be at least two times the body length.
- Confirmation with a bullish candle on the next session strengthens the signal.
- Volume should ideally increase on the hammer day.

Psychology: After a prolonged downtrend, sellers push prices down, creating a long lower shadow. However, buyers step in and push the price back up, closing near the session's high. This shows that despite initial selling, demand has overcome supply. The long lower wick indicates a rejection of lower prices and the potential start of a new uptrend.

Rules:
1. Prior downtrend.
2. Small real body near the high.
3. Lower wick at least twice the body length.
4. Little to no upper wick.
5. Confirmation candle (bullish) next day.

Trading:
- Entry: Wait for a bullish confirmation candle (e.g., a green candle closing above the Hammer's high).
- Stop Loss: Place below the low of the Hammer's wick.
- Target: Use previous resistance levels or a risk‑reward ratio of at least 1:2.

Common Mistakes:
- Trading a Hammer in a sideways market.
- Entering without confirmation.
- Ignoring volume.
- Placing stop loss too tight.
''',
    imagePath: 'assets/images/img.png',
  ),
  PatternModel(
    name: 'Inverted Hammer Candlestick Pattern',
    type: PatternType.bullish,
    shortDesc: 'A reversal pattern at the bottom of a downtrend, with a long upper wick and small lower wick.',
    fullDesc: '''
The Inverted Hammer is a bullish reversal pattern that occurs at the bottom of a downtrend. It has a small real body at the lower end of the trading range with a long upper wick (at least twice the body length). The lower wick is short or absent. It indicates that buyers attempted to push prices higher but were initially rejected, yet the close near the low suggests buyers are still present. The pattern requires confirmation with a bullish candle the next day.

Psychology: During a downtrend, buyers try to rally the price, creating a long upper wick. However, sellers push the price back down to near the open, resulting in a small body at the bottom. This shows that although selling pressure remains, buyers are starting to step in. The long upper wick shows building buying interest. If the next day's candle closes higher, it confirms that buyers have taken control.

Rules:
1. Prior downtrend.
2. Long upper wick (at least twice body length).
3. Small real body near the low.
4. Little to no lower wick.
5. Confirmation: next candle closes above the Inverted Hammer's high.

Trading:
- Entry: Enter a long position after a bullish confirmation candle closes above the pattern's high.
- Stop Loss: Place below the low of the pattern's body.
- Target: Resistance levels or 1:2 risk‑reward.

Common Mistakes:
- Trading without a prior downtrend.
- Entering before confirmation.
- Ignoring volume.
- Placing stop loss too narrow.
''',
    imagePath: 'assets/images/inverted_hammer.png',
  ),
  PatternModel(
    name: 'Bullish Engulfing Candlestick Pattern',
    type: PatternType.bullish,
    shortDesc: 'A two‑candle pattern where a large bullish candle completely engulfs the previous bearish candle.',
    fullDesc: '''
The Bullish Engulfing pattern is a strong bullish reversal signal occurring in a downtrend. It consists of two candles: the first is a red (bearish) candle, followed by a green (bullish) candle whose body completely engulfs the previous day’s body (the wicks may or may not be engulfed). It shows that buyers have overwhelmed sellers and taken control.

Psychology: The first candle continues the downtrend as sellers remain in control. The second candle opens lower, possibly gapping down, which initially suggests continued selling. However, buyers step in aggressively and drive the price up, closing above the open of the first candle. The engulfing of the previous candle's body indicates a complete shift in sentiment.

Rules:
1. Prior downtrend.
2. First candle: bearish (red) with a body of any size.
3. Second candle: bullish (green) with a body that fully covers the first candle's body (wicks optional).
4. Volume: ideally higher on the second candle.
5. The longer the second candle, the stronger the signal.

Trading:
- Entry: Enter a long position at the close of the second candle or next open.
- Stop Loss: Below the low of the second candle's wick.
- Target: Recent resistance levels or 1:2 risk‑reward.

Common Mistakes:
- Trading in a sideways market.
- Ignoring volume.
- Entering too early.
- Not considering overall trend.
''',
    imagePath: 'assets/images/engulfing_candlestick_.jpg',
  ),
  PatternModel(
    name: 'Piercing Line Candlestick Pattern',
    type: PatternType.bullish,
    shortDesc: 'A two‑candle bullish reversal where a green candle closes more than halfway into the previous red candle.',
    fullDesc: '''
The Piercing Line is a bullish reversal pattern that appears in a downtrend. The first candle is a long red candle. The second candle opens lower than the first candle’s low but closes above the midpoint of the first candle’s body. This indicates strong buying pressure after a gap down, suggesting a potential trend reversal.

Psychology: The first candle confirms the downtrend with a long red body. The second candle opens with a gap down, which initially suggests continued selling pressure. However, buyers step in and push the price up, closing above the midpoint of the first candle. This shows that despite a gap lower, demand has overwhelmed supply.

Rules:
1. Prior downtrend.
2. First candle: long red.
3. Second candle: green that opens below the first candle's low and closes above its midpoint.
4. The second candle's close should be above the midpoint but not necessarily engulf.
5. Confirmation with a third bullish candle is recommended.

Trading:
- Entry: Enter after the close of the second candle or next open.
- Stop Loss: Below the low of the second candle's wick.
- Target: Previous resistance or 1:2 risk‑reward.

Common Mistakes:
- Trading when the second candle closes below the first candle's midpoint.
- Entering without a prior downtrend.
- Ignoring confirmation.
''',
    imagePath: 'assets/images/Piercing_line.png',
  ),
  PatternModel(
    name: 'Morning Star Candlestick Pattern',
    type: PatternType.bullish,
    shortDesc: 'A three‑candle pattern signaling a bullish reversal, consisting of a long red, a small-bodied star, and a long green.',
    fullDesc: '''
The Morning Star is a three‑candle bullish reversal pattern that forms after a downtrend. The first candle is a long red candle showing continued selling. The second candle gaps down and has a small body (any color), indicating indecision. The third candle gaps up and closes strongly into the first candle’s body, confirming that buyers have taken control.

Psychology: The first candle continues the downtrend with strong selling. The second candle gaps down but has a small body, indicating indecision and a possible loss of selling momentum. The third candle opens higher and closes strongly into the first candle’s body, showing that buyers have regained confidence and are driving prices up. The gap between the first two candles and the strong third candle create a clear shift in sentiment.

Rules:
1. First candle: long red.
2. Second candle: small body (any color) that gaps down.
3. Third candle: long green that closes at least halfway into the first candle's body.
4. Volume: ideally high on the third candle.

Trading:
- Entry: Enter a long position after the close of the third candle or next open.
- Stop Loss: Below the low of the second candle's wick or the pattern's low.
- Target: Top of the first candle's range or previous resistance.

Common Mistakes:
- Trading when the third candle does not close into the first candle's body.
- Ignoring the gap down.
- Entering before the third candle closes.
''',
    imagePath: 'assets/images/Morning_star.png',
  ),
  PatternModel(
    name: 'Three White Soldiers Candlestick Pattern',
    type: PatternType.bullish,
    shortDesc: 'A strong bullish continuation pattern consisting of three consecutive long green candles.',
    fullDesc: '''
The Three White Soldiers pattern is a bullish continuation pattern that appears after a downtrend or consolidation. It consists of three consecutive long green candles, each closing near its high, with each candle opening within the previous candle’s body. This indicates sustained buying pressure and strong upward momentum.

Psychology: After a period of selling, buyers step in and push prices higher on the first candle. The second candle opens within the first candle’s body and closes higher, showing continued buying interest. The third candle does the same, and all three close near their highs, indicating that buyers are in full control and are willing to buy at higher prices.

Rules:
1. Three consecutive long green candles.
2. Each candle opens within the previous candle’s body.
3. Each candle closes near its high (small or no upper wick).
4. Should appear after a downtrend or consolidation.
5. Volume should ideally increase or remain strong.

Trading:
- Entry: Enter a long position after the close of the third candle.
- Stop Loss: Below the low of the first candle or the pattern's low.
- Target: Fibonacci extensions or previous resistance.

Common Mistakes:
- Trading when candles have long upper wicks (weak closes).
- Entering during a sideways market.
- Ignoring overbought conditions.
''',
    imagePath: 'assets/images/threewhite.png',
  ),
  PatternModel(
    name: 'Bullish Harami Candlestick Pattern',
    type: PatternType.bullish,
    shortDesc: 'A two‑candle pattern where a small green candle is completely inside the previous large red candle.',
    fullDesc: '''
The Bullish Harami is a reversal pattern occurring in a downtrend. The first candle is a large red candle, followed by a smaller green candle that is completely inside the previous candle’s body (including wicks). It suggests that selling pressure is weakening and a reversal may be imminent. The pattern is stronger if the second candle is a doji (Harami Cross).

Psychology: The first candle continues the downtrend with a long red body, indicating strong selling. The second candle opens and trades within the range of the first candle, closing with a small body. This indecision shows that sellers are losing momentum and buyers are beginning to step in. The pattern acts as a warning that the trend may be exhausting.

Rules:
1. First candle: long red.
2. Second candle: small green contained within the first candle's body (including wicks).
3. The smaller the second candle, the greater the indecision.
4. Confirmation with a bullish candle next day is recommended.

Trading:
- Entry: Enter a long position after a bullish confirmation candle closes above the Harami's high.
- Stop Loss: Below the low of the Harami pattern.
- Target: Recent resistance or 1:2 risk‑reward.

Common Mistakes:
- Trading without confirmation.
- Ignoring the prior downtrend.
- Setting stop loss too tight.
''',
    imagePath: 'assets/images/bullish_harami.png',
  ),
  PatternModel(
    name: 'Hanging Man',
    type: PatternType.bearish,
    shortDesc: 'A bearish reversal pattern that appears at the top of an uptrend, with a small body and long lower wick.',
    fullDesc: '''
The Hanging Man is a bearish reversal signal that occurs at the end of an uptrend. It looks identical to a Hammer but appears after a price advance. It has a small real body near the high of the session and a long lower wick (at least twice the body length). The pattern indicates that sellers pushed prices down during the session, but buyers managed to push it back up, though the close is near the high. It requires confirmation with a bearish candle the next day.

Psychology: After an uptrend, sellers attempt to push prices lower, creating a long lower wick. However, buyers step in and drive the price back up to near the open, closing near the high. This shows that despite buying pressure, selling interest is present. The long lower wick indicates that sellers are testing the waters. If the next day’s candle closes lower, it confirms that sellers have gained control.

Rules:
1. Prior uptrend.
2. Long lower wick (at least twice body length).
3. Small real body near the high.
4. Little to no upper wick.
5. Confirmation: next candle closes below the Hanging Man's body or low.

Trading:
- Entry: Enter a short position after a bearish confirmation candle closes below the pattern's low.
- Stop Loss: Above the high of the Hanging Man's wick.
- Target: Support levels or 1:2 risk‑reward.

Common Mistakes:
- Trading without a prior uptrend.
- Entering before confirmation.
- Ignoring overall market structure.
''',
    imagePath: 'assets/images/hanging_man.png',
  ),
  PatternModel(
    name: 'Doji',
    type: PatternType.neutral,
    shortDesc: 'A candle with almost equal open and close, indicating indecision in the market.',
    fullDesc: '''
The Doji is a candlestick with a very small real body (open and close nearly equal). It represents indecision between buyers and sellers. Different types include the long-legged doji (long upper and lower wicks), gravestone doji (long upper wick, no lower wick), and dragonfly doji (long lower wick, no upper wick). When it appears after a strong trend, it can signal a potential reversal.

Psychology: During a session, neither buyers nor sellers can gain control. The open and close are virtually the same, indicating that the forces are balanced. After a trend, this indecision can signal that the trend is losing momentum. A long-legged doji shows extreme volatility and indecision. A gravestone doji (upper wick) suggests that buyers tried to push higher but were rejected. A dragonfly doji (lower wick) suggests sellers tried to push lower but were rejected.

Rules:
1. Open and close nearly equal (very small body).
2. Wicks can be any length (long wicks increase significance).
3. Must appear after a strong trend.
4. Confirmation: a subsequent candle in the opposite direction.

Trading:
- Entry: Wait for a confirmation candle (e.g., a strong bearish candle after a doji in an uptrend, or bullish after a doji in a downtrend).
- Stop Loss: Beyond the doji's high or low depending on direction.
- Target: Support/resistance levels.

Common Mistakes:
- Trading the doji alone without confirmation.
- Ignoring the context – a doji in a range is less meaningful.
- Setting tight stop losses.
''',
    imagePath: 'assets/images/doji.png',
  ),
  PatternModel(
    name: 'Spinning Top',
    type: PatternType.neutral,
    shortDesc: 'A candle with a small body and wicks on both ends, indicating uncertainty.',
    fullDesc: '''
The Spinning Top is a candlestick with a small real body (either color) and long upper and lower wicks. It suggests that neither buyers nor sellers could gain control, resulting in indecision. It often appears during consolidation periods or can signal a potential reversal when found at the end of a strong trend.

Psychology: During the session, both buyers and sellers pushed the price in opposite directions, but neither could sustain control. The long wicks show that both sides attempted to move the price, but the small body indicates that the closing price is near the opening. This tug‑of‑war creates uncertainty. If it appears after a prolonged trend, it may signal that the trend is losing momentum and a reversal or consolidation is likely.

Rules:
1. Small real body.
2. Long upper and lower wicks.
3. Can be bullish or bearish (color less important).
4. Significance increases after a strong trend.
5. Confirmation with a subsequent breakout candle.

Trading:
- Entry: Wait for a breakout above the spinning top's high (for bullish) or below its low (for bearish).
- Stop Loss: Opposite side of the range.
- Target: Measured move or support/resistance.

Common Mistakes:
- Trading the spinning top as a standalone signal.
- Ignoring the overall trend.
- Entering too early before a clear breakout.
''',
    imagePath: 'assets/images/spinning_top.png',
  ),
  PatternModel(
    name: 'The Tri-Star',
    type: PatternType.reversal,
    shortDesc: 'A rare three‑candle pattern where all three candles are dojis, indicating a major reversal.',
    fullDesc: '''
The Tri-Star is a rare and powerful reversal pattern consisting of three consecutive dojis. It suggests extreme indecision and often marks a significant turning point in the market. For a bullish tri-star, the pattern appears after a downtrend; for a bearish tri-star, after an uptrend. The pattern requires confirmation with the next candle.

Psychology: After a strong trend, the market enters a period of extreme indecision where neither buyers nor sellers can take control for three consecutive sessions. This prolonged stalemate indicates that the prior trend has exhausted its momentum. The three dojis show a complete balance of forces. A move in the opposite direction following the pattern confirms that a reversal is underway.

Rules:
1. Three consecutive doji candles (small bodies).
2. Wicks can be any length, but long wicks add significance.
3. Occurs after a strong trend.
4. Confirmation: a subsequent candle moving in the opposite direction of the prior trend.

Trading:
- Entry: Enter after a confirmation candle (e.g., a strong bullish candle after a tri‑star in a downtrend).
- Stop Loss: Beyond the pattern's range (lowest low or highest high).
- Target: Previous support/resistance or Fibonacci levels.

Common Mistakes:
- Trading without confirmation.
- Misidentifying the pattern – ensure all three are true dojis.
- Ignoring the context – a tri‑star in a sideways market is less significant.
''',
    imagePath: 'assets/images/the_tristar.png',
  ),
];

// ==================== MAIN PAGE ====================
class LearnPatternPage extends StatefulWidget {
  const LearnPatternPage({super.key});

  @override
  State<LearnPatternPage> createState() => _LearnPatternPageState();
}

class _LearnPatternPageState extends State<LearnPatternPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  final ScrollController _scrollController = ScrollController();

  // For back button animation
  late AnimationController _buttonAnimationController;
  double _lastScrollOffset = 0;

  // For scroll‑to‑top FAB visibility
  bool _showFab = false;

  // Filter state: null means all
  PatternType? _selectedFilterType;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _buttonAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..value = 1.0;

    _scrollController.addListener(_onScroll);
  }

  List<PatternModel> get _filteredPatterns {
    if (_selectedFilterType == null) return patterns;
    return patterns.where((p) => p.type == _selectedFilterType).toList();
  }

  void _onScroll() {
    final current = _scrollController.offset;
    final direction = current - _lastScrollOffset;
    _lastScrollOffset = current;

    // Back button animation
    if (direction > 0 && current > 50) {
      if (_buttonAnimationController.isCompleted) {
        _buttonAnimationController.reverse();
      }
    } else if (direction < 0 || current <= 20) {
      if (!_buttonAnimationController.isCompleted && _buttonAnimationController.value < 0.9) {
        _buttonAnimationController.forward();
      }
    }

    // Show scroll‑to‑top FAB after scrolling down
    final show = current > 100;
    if (show != _showFab) {
      setState(() {
        _showFab = show;
      });
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _buttonAnimationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredPatterns;
    final animations = List.generate(
      filtered.length,
          (index) => CurvedAnimation(
        parent: _fadeController,
        curve: Interval(index * 0.05, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            title: const Text(
              "Candlestick Patterns",
              style: TextStyle(color: Colors.black87),
            ),
            backgroundColor: Colors.white,
            elevation: 0,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            iconTheme: const IconThemeData(color: Colors.black87),
            floating: true,
            snap: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: const EdgeInsets.only(top: 56, right: 16, left: 16),
                child: Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButton<PatternType?>(
                      value: _selectedFilterType,
                      hint: const Text('All'),
                      underline: const SizedBox(),
                      icon: const Icon(Icons.filter_list),
                      style: const TextStyle(color: Colors.black),
                      dropdownColor: Colors.white,
                      items: [
                        const DropdownMenuItem<PatternType?>(
                          value: null,
                          child: Text('All'),
                        ),
                        for (var type in PatternType.values)
                          DropdownMenuItem<PatternType?>(
                            value: type,
                            child: Row(
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: type.color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(type.name),
                              ],
                            ),
                          ),
                      ],
                      onChanged: (newValue) {
                        setState(() {
                          _selectedFilterType = newValue;
                        });
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 24,
                crossAxisSpacing: 24,
                childAspectRatio: 0.75,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final pattern = filtered[index];
                  final animation = animations[index];
                  return FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: animation,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (_, __, ___) =>
                                  PatternDetailPage(pattern: pattern),
                              transitionsBuilder: (_, animation, __, child) {
                                // Slide from bottom to top
                                const begin = Offset(0, 1);
                                const end = Offset.zero;
                                final tween = Tween(begin: begin, end: end);
                                final offsetAnimation = animation.drive(tween);
                                return SlideTransition(
                                  position: offsetAnimation,
                                  child: child,
                                );
                              },
                            ),
                          );
                        },
                        child: _buildCard(pattern),
                      ),
                    ),
                  );
                },
                childCount: filtered.length,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _showFab
          ? FloatingActionButton(
        onPressed: _scrollToTop,
        backgroundColor: Colors.orange,
        mini: true,
        child: const Icon(Icons.arrow_upward, color: Colors.white),
      )
          : null,
    );
  }

  Widget _buildCard(PatternModel pattern) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          children: [
            Expanded(
              flex: 7,
              child: Container(
                width: double.infinity,
                color: Colors.white,
                child: Hero(
                  tag: pattern.name,
                  child: Image.asset(
                    pattern.imagePath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.image_not_supported,
                      size: 60,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(top: 12),
              decoration: BoxDecoration(
                color: pattern.type.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: pattern.type.color.withOpacity(0.3)),
              ),
              child: Text(
                pattern.type.name,
                style: TextStyle(
                  color: pattern.type.color,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Text(
                  pattern.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== DETAIL PAGE ====================
class PatternDetailPage extends StatefulWidget {
  final PatternModel pattern;
  const PatternDetailPage({super.key, required this.pattern});

  @override
  State<PatternDetailPage> createState() => _PatternDetailPageState();
}

class _PatternDetailPageState extends State<PatternDetailPage>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late AnimationController _buttonAnimationController;
  double _lastScrollOffset = 0;

  @override
  void initState() {
    super.initState();
    _buttonAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..value = 1.0;

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final current = _scrollController.offset;
    final direction = current - _lastScrollOffset;
    _lastScrollOffset = current;

    if (direction > 0 && current > 50) {
      if (_buttonAnimationController.isCompleted) {
        _buttonAnimationController.reverse();
      }
    } else if (direction < 0 || current <= 20) {
      if (!_buttonAnimationController.isCompleted && _buttonAnimationController.value < 0.9) {
        _buttonAnimationController.forward();
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _buttonAnimationController.dispose();
    super.dispose();
  }

  Map<String, String> _extractSections(String fullDesc) {
    final Map<String, String> sections = {};
    final List<String> headers = [
      'Psychology:',
      'Rules:',
      'Trading:',
      'Common Mistakes:',
    ];

    int firstHeaderPos = fullDesc.length;
    for (var header in headers) {
      int pos = fullDesc.indexOf(header);
      if (pos != -1 && pos < firstHeaderPos) firstHeaderPos = pos;
    }

    String intro = fullDesc.substring(0, firstHeaderPos).trim();
    sections['what'] = intro.isEmpty ? "No introduction available." : intro;

    for (int i = 0; i < headers.length; i++) {
      String header = headers[i];
      int start = fullDesc.indexOf(header);
      if (start == -1) continue;
      start += header.length;

      int end = fullDesc.length;
      for (int j = i + 1; j < headers.length; j++) {
        int nextPos = fullDesc.indexOf(headers[j]);
        if (nextPos != -1 && nextPos < end) end = nextPos;
      }

      String content = fullDesc.substring(start, end).trim();
      String key = header.replaceAll(':', '').toLowerCase();
      sections[key] = content.isNotEmpty ? content : "No information available.";
    }

    return sections;
  }

  String _getSectionContent(Map<String, String> sections, String key) {
    return sections[key] ?? "No information available.";
  }

  @override
  Widget build(BuildContext context) {
    final sections = _extractSections(widget.pattern.fullDesc);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Hero(
                    tag: widget.pattern.name,
                    child: Image.asset(
                      widget.pattern.imagePath,
                      height: 280,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.image_not_supported,
                        size: 80,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                    decoration: BoxDecoration(
                      color: widget.pattern.type.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: widget.pattern.type.color.withOpacity(0.3)),
                    ),
                    child: Text(
                      widget.pattern.type.name,
                      style: TextStyle(
                        color: widget.pattern.type.color,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildExpandableSection(
                  "📖 What is this pattern?",
                  _getSectionContent(sections, 'what'),
                  widget.pattern.type.color,
                ),
                const SizedBox(height: 12),
                _buildExpandableSection(
                  "🧠 Market Psychology",
                  _getSectionContent(sections, 'psychology'),
                  widget.pattern.type.color,
                ),
                const SizedBox(height: 12),
                _buildExpandableSection(
                  "📏 Formation Rules",
                  _getSectionContent(sections, 'rules'),
                  widget.pattern.type.color,
                ),
                const SizedBox(height: 12),
                _buildExpandableSection(
                  "📈 How to Trade",
                  _getSectionContent(sections, 'trading'),
                  widget.pattern.type.color,
                ),
                const SizedBox(height: 12),
                _buildExpandableSection(
                  "⚠️ Common Mistakes",
                  _getSectionContent(sections, 'common mistakes'),
                  widget.pattern.type.color,
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
          Positioned(
            top: 16,
            left: 16,
            child: AnimatedBuilder(
              animation: _buttonAnimationController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, -30 * (1 - _buttonAnimationController.value)),
                  child: Opacity(
                    opacity: _buttonAnimationController.value,
                    child: SafeArea(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: Colors.black87,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableSection(String title, String content, Color accentColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontSize: 16,
          ),
        ),
        iconColor: accentColor,
        collapsedIconColor: accentColor,
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Text(
            content,
            style: const TextStyle(
              color: Colors.black54,
              height: 1.5,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}