import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const FoodRushApp());
}

// ═══════════════════════════════════════════════════════════════
//  THEME & COLORS
// ═══════════════════════════════════════════════════════════════
class K {
  static const bg = Color(0xFF0A0A0F);
  static const card = Color(0xFF13131A);
  static const glass = Color(0xFF1E1E2E);
  static const gold = Color(0xFFFFD166);
  static const coral = Color(0xFFFF6B6B);
  static const cyan = Color(0xFF06D6A0);
  static const purple = Color(0xFFBB86FC);
  static const blue = Color(0xFF4CC9F0);
  static const pink = Color(0xFFF72585);
  static const tp = Color(0xFFF0F0FF);
  static const ts = Color(0xFF8888AA);
  static const tm = Color(0xFF44445A);
  static const veg = Color(0xFF06D6A0);
  static const nonveg = Color(0xFFFF6B6B);

  static const List<List<Color>> catGrad = [
    [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
    [Color(0xFF06D6A0), Color(0xFF0CB4A0)],
    [Color(0xFFF093FB), Color(0xFFF5576C)],
    [Color(0xFF4CC9F0), Color(0xFF4361EE)],
    [Color(0xFFFFD166), Color(0xFFFF8C42)],
    [Color(0xFFBB86FC), Color(0xFF7B2FBE)],
  ];

  static const moodGrad = [
    [Color(0xFFFFD166), Color(0xFFFF8E53)],
    [Color(0xFF4CC9F0), Color(0xFF4361EE)],
    [Color(0xFF06D6A0), Color(0xFF0CB4A0)],
    [Color(0xFFF72585), Color(0xFFBB86FC)],
  ];
}

// ═══════════════════════════════════════════════════════════════
//  MODELS
// ═══════════════════════════════════════════════════════════════
class FoodItem {
  final String id, name, emoji, desc, category, deliveryTime;
  final double price, rating, calories;
  final bool isVeg;
  final List<String> tags;
  bool isFav;
  int qty;

  FoodItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.desc,
    required this.category,
    required this.deliveryTime,
    required this.price,
    required this.rating,
    required this.calories,
    required this.isVeg,
    this.tags = const [],
    this.isFav = false,
    this.qty = 0,
  });

  FoodItem copyWith({int? qty, bool? isFav}) => FoodItem(
    id: id,
    name: name,
    emoji: emoji,
    desc: desc,
    category: category,
    deliveryTime: deliveryTime,
    price: price,
    rating: rating,
    calories: calories,
    isVeg: isVeg,
    tags: tags,
    isFav: isFav ?? this.isFav,
    qty: qty ?? this.qty,
  );
}

class Offer {
  final String title, sub, emoji;
  final List<Color> grad;
  const Offer(this.title, this.sub, this.emoji, this.grad);
}

// ═══════════════════════════════════════════════════════════════
//  STATIC DATA
// ═══════════════════════════════════════════════════════════════
final List<Offer> offers = [
  const Offer('50% OFF First Order', 'Use code RUSH50', '🎉', [
    Color(0xFFFF6B6B),
    Color(0xFFFF8E53),
  ]),
  const Offer('Free Delivery Today', 'On orders above ₹199', '🛵', [
    Color(0xFF4CC9F0),
    Color(0xFF4361EE),
  ]),
  const Offer('Study Booster Combo', 'Brain food for toppers', '🧠', [
    Color(0xFF06D6A0),
    Color(0xFF4361EE),
  ]),
  const Offer('Midnight Snacks Live', 'Delivering till 3 AM', '🌙', [
    Color(0xFFBB86FC),
    Color(0xFFF72585),
  ]),
];

final List<Map<String, dynamic>> categories = [
  {'name': 'Fast Food', 'emoji': '🍔', 'grad': K.catGrad[0]},
  {'name': 'Healthy Meals', 'emoji': '🥗', 'grad': K.catGrad[1]},
  {'name': 'Desserts', 'emoji': '🍰', 'grad': K.catGrad[2]},
  {'name': 'Beverages', 'emoji': '🥤', 'grad': K.catGrad[3]},
  {'name': 'Combo Deals', 'emoji': '🎁', 'grad': K.catGrad[4]},
  {'name': 'Surprise Me', 'emoji': '✨', 'grad': K.catGrad[5]},
];

final List<Map<String, dynamic>> moods = [
  {'label': 'Happy', 'emoji': '😄', 'grad': K.moodGrad[0]},
  {'label': 'Tired', 'emoji': '😴', 'grad': K.moodGrad[1]},
  {'label': 'Study Time', 'emoji': '📚', 'grad': K.moodGrad[2]},
  {'label': 'Party Mode', 'emoji': '🎉', 'grad': K.moodGrad[3]},
];

List<FoodItem> buildMenu() => [
  FoodItem(
    id: 'f1',
    name: 'Smash Burger',
    emoji: '🍔',
    desc: 'Double patty, secret sauce, crispy jalapeños.',
    category: 'Fast Food',
    deliveryTime: '10 min',
    price: 249,
    rating: 4.8,
    calories: 520,
    isVeg: false,
    tags: ['popular', 'midnight'],
  ),
  FoodItem(
    id: 'f2',
    name: 'Pepperoni Pizza',
    emoji: '🍕',
    desc: 'Thin crust, triple cheese, premium pepperoni.',
    category: 'Fast Food',
    deliveryTime: '15 min',
    price: 349,
    rating: 4.7,
    calories: 680,
    isVeg: false,
    tags: ['popular', 'party'],
  ),
  FoodItem(
    id: 'f3',
    name: 'Loaded Fries',
    emoji: '🍟',
    desc: 'Cheese sauce, jalapeños, sour cream drizzle.',
    category: 'Fast Food',
    deliveryTime: '8 min',
    price: 149,
    rating: 4.5,
    calories: 420,
    isVeg: true,
    tags: ['quick', 'midnight'],
  ),
  FoodItem(
    id: 'f4',
    name: 'Chicken Wrap',
    emoji: '🌯',
    desc: 'Grilled chicken, avocado, chipotle mayo.',
    category: 'Fast Food',
    deliveryTime: '12 min',
    price: 199,
    rating: 4.6,
    calories: 480,
    isVeg: false,
    tags: ['popular'],
  ),
  FoodItem(
    id: 'f5',
    name: 'Avocado Power Bowl',
    emoji: '🥗',
    desc: 'Quinoa, roasted veggies, lemon tahini.',
    category: 'Healthy Meals',
    deliveryTime: '15 min',
    price: 279,
    rating: 4.9,
    calories: 320,
    isVeg: true,
    tags: ['healthy', 'study', 'happy'],
  ),
  FoodItem(
    id: 'f6',
    name: 'Protein Salad',
    emoji: '🥙',
    desc: 'Grilled paneer, chickpeas, pomegranate.',
    category: 'Healthy Meals',
    deliveryTime: '12 min',
    price: 229,
    rating: 4.7,
    calories: 280,
    isVeg: true,
    tags: ['healthy', 'study'],
  ),
  FoodItem(
    id: 'f7',
    name: 'Detox Smoothie Bowl',
    emoji: '🫐',
    desc: 'Acai, chia seeds, mixed berries, granola.',
    category: 'Healthy Meals',
    deliveryTime: '10 min',
    price: 249,
    rating: 4.8,
    calories: 240,
    isVeg: true,
    tags: ['healthy', 'happy'],
  ),
  FoodItem(
    id: 'f8',
    name: 'Grilled Salmon',
    emoji: '🐟',
    desc: 'Lemon herb butter, steamed veggies, brown rice.',
    category: 'Healthy Meals',
    deliveryTime: '20 min',
    price: 399,
    rating: 4.9,
    calories: 390,
    isVeg: false,
    tags: ['healthy', 'tired'],
  ),
  FoodItem(
    id: 'f9',
    name: 'Choco Lava Cake',
    emoji: '🎂',
    desc: 'Molten Belgian chocolate, vanilla ice cream.',
    category: 'Desserts',
    deliveryTime: '12 min',
    price: 179,
    rating: 4.9,
    calories: 460,
    isVeg: true,
    tags: ['happy', 'party', 'midnight'],
  ),
  FoodItem(
    id: 'f10',
    name: 'Tiramisu',
    emoji: '🍰',
    desc: 'Espresso-soaked ladyfingers, mascarpone.',
    category: 'Desserts',
    deliveryTime: '10 min',
    price: 199,
    rating: 4.8,
    calories: 380,
    isVeg: true,
    tags: ['happy', 'study'],
  ),
  FoodItem(
    id: 'f11',
    name: 'Kulfi Trio',
    emoji: '🍦',
    desc: 'Pistachio, rose & malai on stick.',
    category: 'Desserts',
    deliveryTime: '8 min',
    price: 129,
    rating: 4.7,
    calories: 290,
    isVeg: true,
    tags: ['happy', 'midnight'],
  ),
  FoodItem(
    id: 'f12',
    name: 'Mango Cheesecake',
    emoji: '🍮',
    desc: 'New York style, Alphonso mango coulis.',
    category: 'Desserts',
    deliveryTime: '15 min',
    price: 219,
    rating: 4.8,
    calories: 410,
    isVeg: true,
    tags: ['happy', 'party'],
  ),
  FoodItem(
    id: 'f13',
    name: 'Cold Brew Nitro',
    emoji: '☕',
    desc: '18h cold brew, nitrogen-infused, zero sugar.',
    category: 'Beverages',
    deliveryTime: '5 min',
    price: 149,
    rating: 4.9,
    calories: 10,
    isVeg: true,
    tags: ['study', 'tired'],
  ),
  FoodItem(
    id: 'f14',
    name: 'Mango Alphonso Shake',
    emoji: '🥭',
    desc: 'Real Alphonso pulp, oat milk, cardamom.',
    category: 'Beverages',
    deliveryTime: '5 min',
    price: 129,
    rating: 4.8,
    calories: 220,
    isVeg: true,
    tags: ['happy', 'tired'],
  ),
  FoodItem(
    id: 'f15',
    name: 'Berry Burst Smoothie',
    emoji: '🍓',
    desc: 'Strawberry, blueberry, banana, flax seeds.',
    category: 'Beverages',
    deliveryTime: '8 min',
    price: 159,
    rating: 4.7,
    calories: 180,
    isVeg: true,
    tags: ['healthy', 'study'],
  ),
  FoodItem(
    id: 'f16',
    name: 'Sparkling Lemonade',
    emoji: '🍋',
    desc: 'Himalayan salt, fresh mint, pink lemonade.',
    category: 'Beverages',
    deliveryTime: '5 min',
    price: 99,
    rating: 4.6,
    calories: 80,
    isVeg: true,
    tags: ['happy', 'midnight'],
  ),
  FoodItem(
    id: 'f17',
    name: 'Study Booster Combo',
    emoji: '🧠',
    desc: 'Cold brew + protein bar + energy bite.',
    category: 'Combo Deals',
    deliveryTime: '10 min',
    price: 299,
    rating: 4.9,
    calories: 310,
    isVeg: true,
    tags: ['study', 'tired'],
  ),
  FoodItem(
    id: 'f18',
    name: 'Party Platter',
    emoji: '🎉',
    desc: 'Loaded nachos, wings, dips, sliders.',
    category: 'Combo Deals',
    deliveryTime: '20 min',
    price: 599,
    rating: 4.8,
    calories: 980,
    isVeg: false,
    tags: ['party'],
  ),
  FoodItem(
    id: 'f19',
    name: 'Midnight Hunger Pack',
    emoji: '🌙',
    desc: 'Fries + burger + cold coffee — 2 AM sorted.',
    category: 'Combo Deals',
    deliveryTime: '15 min',
    price: 349,
    rating: 4.7,
    calories: 720,
    isVeg: false,
    tags: ['midnight'],
  ),
  FoodItem(
    id: 'f20',
    name: 'Healthy Day Starter',
    emoji: '🌅',
    desc: 'Smoothie bowl + avocado toast + green tea.',
    category: 'Combo Deals',
    deliveryTime: '15 min',
    price: 329,
    rating: 4.8,
    calories: 390,
    isVeg: true,
    tags: ['healthy', 'happy'],
  ),
];

// ═══════════════════════════════════════════════════════════════
//  CART STATE
// ═══════════════════════════════════════════════════════════════
class CartState extends ChangeNotifier {
  final Map<String, int> _items = {};
  final List<FoodItem> _menu;

  CartState(this._menu);

  Map<String, int> get items => Map.unmodifiable(_items);
  int get count => _items.values.fold(0, (a, b) => a + b);
  double get total => _items.entries.fold(0, (sum, e) {
    final item = _menu.firstWhere((f) => f.id == e.key, orElse: () => _menu[0]);
    return sum + item.price * e.value;
  });

  List<MapEntry<FoodItem, int>> get cartItems => _items.entries
      .map(
        (e) => MapEntry(
          _menu.firstWhere((f) => f.id == e.key, orElse: () => _menu[0]),
          e.value,
        ),
      )
      .where((e) => e.value > 0)
      .toList();

  void add(String id) {
    _items[id] = (_items[id] ?? 0) + 1;
    notifyListeners();
  }

  void remove(String id) {
    if ((_items[id] ?? 0) > 0) {
      _items[id] = _items[id]! - 1;
      if (_items[id] == 0) _items.remove(id);
    }
    notifyListeners();
  }

  int qty(String id) => _items[id] ?? 0;
  void clear() {
    _items.clear();
    notifyListeners();
  }
}

// ═══════════════════════════════════════════════════════════════
//  APP ROOT
// ═══════════════════════════════════════════════════════════════
class FoodRushApp extends StatelessWidget {
  const FoodRushApp({super.key});

  @override
  Widget build(BuildContext ctx) {
    final menu = buildMenu();
    final cartState = CartState(menu);
    return _InheritedCart(
      cart: cartState,
      child: MaterialApp(
        title: 'FoodRush AI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: K.bg,
          colorScheme: const ColorScheme.dark(
            primary: K.gold,
            secondary: K.coral,
            surface: K.card,
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (_) => SplashScreen(menu: menu),
          '/home': (_) => HomeScreen(menu: menu),
          '/cart': (_) => const CartScreen(),
        },
      ),
    );
  }
}

// ─── Inherited Cart ───────────────────────────────────────────
class _InheritedCart extends InheritedNotifier<CartState> {
  const _InheritedCart({required CartState cart, required super.child})
    : super(notifier: cart);
  static CartState of(BuildContext ctx) =>
      ctx.dependOnInheritedWidgetOfExactType<_InheritedCart>()!.notifier!;
}

// ═══════════════════════════════════════════════════════════════
//  SPLASH SCREEN
// ═══════════════════════════════════════════════════════════════
class SplashScreen extends StatefulWidget {
  final List<FoodItem> menu;
  const SplashScreen({super.key, required this.menu});
  @override
  State<SplashScreen> createState() => _SplashState();
}

class _SplashState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ac;
  late Animation<double> _scale, _fade;

  @override
  void initState() {
    super.initState();
    _ac = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _scale = Tween(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _ac, curve: Curves.elasticOut));
    _fade = CurvedAnimation(parent: _ac, curve: Curves.easeIn);
    _ac.forward();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A0A0F), Color(0xFF1A0A1F), Color(0xFF0A0A0F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: FadeTransition(
          opacity: _fade,
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(colors: [K.coral, K.gold]),
                    boxShadow: [
                      BoxShadow(
                        color: K.coral.withOpacity(0.5),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('🍔', style: TextStyle(fontSize: 48)),
                  ),
                ),
                const SizedBox(height: 24),
                ShaderMask(
                  shaderCallback: (b) => const LinearGradient(
                    colors: [K.gold, K.coral],
                  ).createShader(b),
                  child: const Text(
                    'FoodRush AI',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Smarter. Faster. Tastier.',
                  style: TextStyle(color: K.ts, fontSize: 15, letterSpacing: 1),
                ),
                const SizedBox(height: 48),
                SizedBox(
                  width: 200,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      backgroundColor: K.tm,
                      valueColor: const AlwaysStoppedAnimation(K.gold),
                      minHeight: 3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

// ═══════════════════════════════════════════════════════════════
//  HOME SCREEN
// ═══════════════════════════════════════════════════════════════
class HomeScreen extends StatefulWidget {
  final List<FoodItem> menu;
  const HomeScreen({super.key, required this.menu});
  @override
  State<HomeScreen> createState() => _HomeState();
}

class _HomeState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;
  late PageController _offerCtrl;
  late Timer _offerTimer;
  int _offerPage = 0;
  int _selectedMood = -1;
  String _selectedCat = '';
  String _search = '';
  late List<FoodItem> _menu;
  final rng = Random();

  @override
  void initState() {
    super.initState();
    _menu = widget.menu;
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
    _offerCtrl = PageController(viewportFraction: 0.92);
    _offerTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_offerCtrl.hasClients) {
        _offerPage = (_offerPage + 1) % offers.length;
        _offerCtrl.animateToPage(
          _offerPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _offerCtrl.dispose();
    _offerTimer.cancel();
    super.dispose();
  }

  List<FoodItem> get _filtered {
    var list = _menu;
    if (_search.isNotEmpty) {
      list = list
          .where(
            (i) =>
                i.name.toLowerCase().contains(_search.toLowerCase()) ||
                i.category.toLowerCase().contains(_search.toLowerCase()),
          )
          .toList();
    }
    if (_selectedCat.isNotEmpty && _selectedCat != 'Surprise Me') {
      list = list.where((i) => i.category == _selectedCat).toList();
    }
    if (_selectedCat == 'Surprise Me') {
      list = [...list]..shuffle(rng);
      list = list.take(4).toList();
    }
    if (_selectedMood >= 0) {
      final moodTag = ['happy', 'tired', 'study', 'party'][_selectedMood];
      list = list.where((i) => i.tags.contains(moodTag)).toList();
    }
    return list;
  }

  List<FoodItem> get _moodItems {
    if (_selectedMood < 0) return [];
    final moodTag = ['happy', 'tired', 'study', 'party'][_selectedMood];
    return _menu.where((i) => i.tags.contains(moodTag)).take(4).toList();
  }

  void _surpriseMe() {
    final item = _menu[rng.nextInt(_menu.length)];
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _SurpriseSheet(item: item),
    );
  }

  @override
  Widget build(BuildContext ctx) {
    final cart = _InheritedCart.of(ctx);
    return Scaffold(
      backgroundColor: K.bg,
      drawer: _Drawer(),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: CustomScrollView(
          slivers: [
            _buildAppBar(cart),
            SliverToBoxAdapter(child: _buildSearchBar()),
            SliverToBoxAdapter(child: _buildOfferBanner()),
            SliverToBoxAdapter(child: _buildDeliveryChips()),
            SliverToBoxAdapter(
              child: _buildSectionTitle('🍽  Categories', K.gold),
            ),
            SliverToBoxAdapter(child: _buildCategoryRow()),
            SliverToBoxAdapter(
              child: _buildSectionTitle('🧠  Mood-Based AI', K.cyan),
            ),
            SliverToBoxAdapter(child: _buildMoodRow()),
            if (_moodItems.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: _buildSectionTitle('✨  Recommended for You', K.purple),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => _FoodCard(item: _moodItems[i], menu: _menu),
                    childCount: _moodItems.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                ),
              ),
            ],
            SliverToBoxAdapter(
              child: _buildSectionTitle('🌙  Midnight Snacks', K.pink),
            ),
            SliverToBoxAdapter(child: _buildMidnightRow()),
            SliverToBoxAdapter(child: _buildStudyBoosterBanner()),
            SliverToBoxAdapter(
              child: _buildSectionTitle(
                _selectedCat.isNotEmpty ? '📂  $_selectedCat' : '🔥  All Items',
                K.coral,
                action: _selectedCat.isNotEmpty
                    ? TextButton(
                        onPressed: () => setState(() {
                          _selectedCat = '';
                          _selectedMood = -1;
                        }),
                        child: const Text(
                          'Clear',
                          style: TextStyle(color: K.coral, fontSize: 12),
                        ),
                      )
                    : null,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => _FoodCard(item: _filtered[i], menu: _menu),
                  childCount: _filtered.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _surpriseMe,
        backgroundColor: K.purple,
        icon: const Text('🎲', style: TextStyle(fontSize: 20)),
        label: const Text(
          'Surprise Me!',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // ── AppBar ────────────────────────────────────────────────
  SliverAppBar _buildAppBar(CartState cart) => SliverAppBar(
    pinned: true,
    backgroundColor: K.bg,
    elevation: 0,
    scrolledUnderElevation: 0,
    expandedHeight: 70,
    leading: Builder(
      builder: (ctx) => GestureDetector(
        onTap: () => Scaffold.of(ctx).openDrawer(),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: K.glass,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: const Icon(Icons.menu_rounded, color: K.tp, size: 20),
        ),
      ),
    ),
    title: ShaderMask(
      shaderCallback: (b) =>
          const LinearGradient(colors: [K.gold, K.coral]).createShader(b),
      child: const Text(
        'FoodRush AI',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    ),
    actions: [
      GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/cart'),
        child: Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [K.coral, K.gold]),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: K.coral.withOpacity(0.35),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.shopping_bag_outlined,
                color: Colors.white,
                size: 18,
              ),
              if (cart.count > 0) ...[
                const SizedBox(width: 6),
                Text(
                  '${cart.count}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ],
    flexibleSpace: FlexibleSpaceBar(
      background: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [K.bg, Color(0xFF100A1F)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: const Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 60),
            child: Text(
              'Hey Foodie! 👋  What are you craving?',
              style: TextStyle(color: K.ts, fontSize: 12, letterSpacing: 0.3),
            ),
          ),
        ),
      ),
    ),
  );

  // ── Search ────────────────────────────────────────────────
  Widget _buildSearchBar() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
    child: Container(
      decoration: BoxDecoration(
        color: K.glass,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(color: K.purple.withOpacity(0.08), blurRadius: 12),
        ],
      ),
      child: TextField(
        onChanged: (v) => setState(() => _search = v),
        style: const TextStyle(color: K.tp),
        decoration: const InputDecoration(
          hintText: 'Search meals, combos, moods...',
          hintStyle: TextStyle(color: K.ts, fontSize: 14),
          prefixIcon: Icon(Icons.search_rounded, color: K.gold, size: 22),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    ),
  );

  // ── Offer Banner ──────────────────────────────────────────
  Widget _buildOfferBanner() => SizedBox(
    height: 130,
    child: PageView.builder(
      controller: _offerCtrl,
      itemCount: offers.length,
      itemBuilder: (_, i) {
        final o = offers[i];
        return Container(
          margin: const EdgeInsets.fromLTRB(8, 14, 8, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(colors: o.grad),
            boxShadow: [
              BoxShadow(
                color: o.grad[0].withOpacity(0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -20,
                top: -20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.08),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            o.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            o.sub,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Grab Now →',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(o.emoji, style: const TextStyle(fontSize: 52)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  // ── Delivery Chips ────────────────────────────────────────
  Widget _buildDeliveryChips() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
    child: Row(
      children: [
        _DeliveryChip('⚡ 10 min', K.coral),
        const SizedBox(width: 10),
        _DeliveryChip('🛵 20 min', K.cyan),
        const SizedBox(width: 10),
        _DeliveryChip('📅 Schedule', K.purple),
      ],
    ),
  );

  Widget _DeliveryChip(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: color.withOpacity(0.12),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withOpacity(0.3)),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700),
    ),
  );

  // ── Section Title ─────────────────────────────────────────
  Widget _buildSectionTitle(String t, Color accent, {Widget? action}) =>
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [accent, accent.withOpacity(0.3)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                t,
                style: const TextStyle(
                  color: K.tp,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
            ),
            ?action,
          ],
        ),
      );

  // ── Category Row ──────────────────────────────────────────
  Widget _buildCategoryRow() => SizedBox(
    height: 90,
    child: ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      itemBuilder: (_, i) {
        final cat = categories[i];
        final selected = _selectedCat == cat['name'];
        return GestureDetector(
          onTap: () =>
              setState(() => _selectedCat = selected ? '' : cat['name']),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 72,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: selected
                  ? LinearGradient(colors: cat['grad'] as List<Color>)
                  : null,
              color: selected ? null : K.glass,
              border: Border.all(
                color: selected
                    ? Colors.transparent
                    : Colors.white.withOpacity(0.08),
              ),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: (cat['grad'] as List<Color>)[0].withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(cat['emoji'], style: const TextStyle(fontSize: 26)),
                const SizedBox(height: 4),
                Text(
                  cat['name'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? Colors.white : K.ts,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );

  // ── Mood Row ──────────────────────────────────────────────
  Widget _buildMoodRow() => SizedBox(
    height: 80,
    child: ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      scrollDirection: Axis.horizontal,
      itemCount: moods.length,
      itemBuilder: (_, i) {
        final m = moods[i];
        final sel = _selectedMood == i;
        return GestureDetector(
          onTap: () => setState(() => _selectedMood = sel ? -1 : i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: sel
                  ? LinearGradient(colors: m['grad'] as List<Color>)
                  : null,
              color: sel ? null : K.glass,
              border: Border.all(
                color: sel
                    ? Colors.transparent
                    : Colors.white.withOpacity(0.08),
              ),
              boxShadow: sel
                  ? [
                      BoxShadow(
                        color: (m['grad'] as List<Color>)[0].withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(m['emoji'], style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Text(
                  m['label'],
                  style: TextStyle(
                    color: sel ? Colors.white : K.ts,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );

  // ── Midnight Row ──────────────────────────────────────────
  Widget _buildMidnightRow() {
    final items = _menu
        .where((i) => i.tags.contains('midnight'))
        .take(4)
        .toList();
    return SizedBox(
      height: 110,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          return GestureDetector(
            onTap: () => _openDetail(item),
            child: Container(
              width: 160,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: K.glass,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: K.pink.withOpacity(0.2)),
                boxShadow: [
                  BoxShadow(color: K.pink.withOpacity(0.08), blurRadius: 12),
                ],
              ),
              child: Row(
                children: [
                  Text(item.emoji, style: const TextStyle(fontSize: 32)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: K.tp,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '₹${item.price.toInt()}',
                          style: const TextStyle(
                            color: K.pink,
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Study Booster Banner ──────────────────────────────────
  Widget _buildStudyBoosterBanner() => GestureDetector(
    onTap: () => setState(() {
      _selectedCat = 'Combo Deals';
      _selectedMood = 2;
    }),
    child: Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF06D6A0), Color(0xFF4361EE)],
        ),
        boxShadow: [
          BoxShadow(
            color: K.cyan.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'EXCLUSIVE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Study Booster\nMeals 🧠',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Brain food for exam warriors',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            children: [
              const Text('📚', style: TextStyle(fontSize: 40)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Order Now',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  void _openDetail(FoodItem item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _DetailSheet(item: item, menu: _menu),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
//  FOOD CARD WIDGET
// ═══════════════════════════════════════════════════════════════
class _FoodCard extends StatefulWidget {
  final FoodItem item;
  final List<FoodItem> menu;
  const _FoodCard({required this.item, required this.menu});
  @override
  State<_FoodCard> createState() => _FoodCardState();
}

class _FoodCardState extends State<_FoodCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ac;
  late FoodItem item;

  @override
  void initState() {
    super.initState();
    item = widget.item;
    _ac = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.95,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    final cart = _InheritedCart.of(ctx);
    final qty = cart.qty(item.id);
    return ScaleTransition(
      scale: _ac,
      child: GestureDetector(
        onTapDown: (_) => _ac.reverse(),
        onTapUp: (_) {
          _ac.forward();
          _openDetail(ctx);
        },
        onTapCancel: () => _ac.forward(),
        child: Container(
          decoration: BoxDecoration(
            color: K.glass,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top panel
              Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  gradient: LinearGradient(
                    colors: [
                      (item.isVeg ? K.veg : K.coral).withOpacity(0.15),
                      (item.isVeg ? K.veg : K.coral).withOpacity(0.05),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Hero(
                        tag: 'food_${item.id}',
                        child: Text(
                          item.emoji,
                          style: const TextStyle(fontSize: 48),
                        ),
                      ),
                    ),
                    // Veg badge
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: item.isVeg ? K.veg : K.coral,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Center(
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: item.isVeg ? K.veg : K.coral,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Fav button
                    Positioned(
                      top: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: () => setState(
                          () => item = item.copyWith(isFav: !item.isFav),
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, anim) =>
                              ScaleTransition(scale: anim, child: child),
                          child: Icon(
                            item.isFav
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            key: ValueKey(item.isFav),
                            color: item.isFav ? K.coral : K.tm,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    // Delivery time
                    Positioned(
                      bottom: 6,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          item.deliveryTime,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: K.tp,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.desc,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: K.ts,
                          fontSize: 10,
                          height: 1.3,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: K.gold,
                            size: 13,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '${item.rating}',
                            style: const TextStyle(
                              color: K.gold,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '🔥 ${item.calories.toInt()} cal',
                            style: const TextStyle(color: K.ts, fontSize: 9),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            '₹${item.price.toInt()}',
                            style: const TextStyle(
                              color: K.gold,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const Spacer(),
                          // Cart controls
                          qty == 0
                              ? GestureDetector(
                                  onTap: () {
                                    cart.add(item.id);
                                    ScaffoldMessenger.of(ctx).showSnackBar(
                                      SnackBar(
                                        content: Text('${item.name} added! 🎉'),
                                        backgroundColor: K.glass,
                                        behavior: SnackBarBehavior.floating,
                                        duration: const Duration(seconds: 1),
                                        margin: const EdgeInsets.all(12),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [K.coral, K.gold],
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text(
                                      '+ Add',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                )
                              : Container(
                                  decoration: BoxDecoration(
                                    color: K.card,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: K.coral.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      GestureDetector(
                                        onTap: () => cart.remove(item.id),
                                        child: SizedBox(
                                          width: 26,
                                          height: 26,
                                          child: const Icon(
                                            Icons.remove_rounded,
                                            color: K.coral,
                                            size: 14,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '$qty',
                                        style: const TextStyle(
                                          color: K.tp,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () => cart.add(item.id),
                                        child: SizedBox(
                                          width: 26,
                                          height: 26,
                                          child: const Icon(
                                            Icons.add_rounded,
                                            color: K.cyan,
                                            size: 14,
                                          ),
                                        ),
                                      ),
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
        ),
      ),
    );
  }

  void _openDetail(BuildContext ctx) => showModalBottomSheet(
    context: ctx,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _DetailSheet(item: item, menu: widget.menu),
  );
}

// ═══════════════════════════════════════════════════════════════
//  DETAIL BOTTOM SHEET
// ═══════════════════════════════════════════════════════════════
class _DetailSheet extends StatelessWidget {
  final FoodItem item;
  final List<FoodItem> menu;
  const _DetailSheet({required this.item, required this.menu});

  @override
  Widget build(BuildContext ctx) {
    final cart = _InheritedCart.of(ctx);
    return Container(
      height: MediaQuery.of(ctx).size.height * 0.65,
      decoration: const BoxDecoration(
        color: K.glass,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: K.tm,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Hero(
                        tag: 'food_${item.id}',
                        child: Text(
                          item.emoji,
                          style: const TextStyle(fontSize: 60),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                color: K.tp,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: item.isVeg ? K.veg : K.coral,
                                    ),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: item.isVeg ? K.veg : K.coral,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  item.isVeg ? 'Pure Veg' : 'Non-Veg',
                                  style: TextStyle(
                                    color: item.isVeg ? K.veg : K.coral,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  color: K.gold,
                                  size: 16,
                                ),
                                Text(
                                  ' ${item.rating}',
                                  style: const TextStyle(
                                    color: K.gold,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Icon(
                                  Icons.schedule_rounded,
                                  color: K.ts,
                                  size: 14,
                                ),
                                Text(
                                  ' ${item.deliveryTime}',
                                  style: const TextStyle(
                                    color: K.ts,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  '🔥 ${item.calories.toInt()} cal',
                                  style: const TextStyle(
                                    color: K.ts,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    item.desc,
                    style: const TextStyle(
                      color: K.ts,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    children: item.tags
                        .map(
                          (t) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: K.card,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: K.purple.withOpacity(0.3),
                              ),
                            ),
                            child: Text(
                              '#$t',
                              style: const TextStyle(
                                color: K.purple,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Price',
                            style: TextStyle(color: K.ts, fontSize: 12),
                          ),
                          Text(
                            '₹${item.price.toInt()}',
                            style: const TextStyle(
                              color: K.gold,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          cart.add(item.id);
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(ctx).showSnackBar(
                            SnackBar(
                              content: Text('${item.name} added to cart! 🛒'),
                              backgroundColor: K.glass,
                              behavior: SnackBarBehavior.floating,
                              margin: const EdgeInsets.all(12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [K.coral, K.gold],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: K.coral.withOpacity(0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Text(
                            'Add to Cart 🛒',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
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
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
//  SURPRISE SHEET
// ═══════════════════════════════════════════════════════════════
class _SurpriseSheet extends StatelessWidget {
  final FoodItem item;
  const _SurpriseSheet({required this.item});

  @override
  Widget build(BuildContext ctx) {
    final cart = _InheritedCart.of(ctx);
    return Container(
      height: 320,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        gradient: const LinearGradient(colors: [K.glass, Color(0xFF1A0A2E)]),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: K.tm,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '🎲 Today\'s Surprise!',
              style: TextStyle(
                color: K.purple,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(colors: [K.purple, K.pink]),
                    boxShadow: [
                      BoxShadow(
                        color: K.purple.withOpacity(0.4),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      item.emoji,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                          color: K.tp,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.desc,
                        maxLines: 2,
                        style: const TextStyle(
                          color: K.ts,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '₹${item.price.toInt()}',
                        style: const TextStyle(
                          color: K.gold,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: K.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.08),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Skip',
                          style: TextStyle(
                            color: K.ts,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: () {
                      cart.add(item.id);
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(
                          content: const Text('Surprise added to cart! 🎉'),
                          backgroundColor: K.glass,
                          behavior: SnackBarBehavior.floating,
                          margin: const EdgeInsets.all(12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [K.purple, K.pink],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: K.purple.withOpacity(0.35),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          'Order This! 🛒',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
//  CART SCREEN
// ═══════════════════════════════════════════════════════════════
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext ctx) {
    final cart = _InheritedCart.of(ctx);
    final items = cart.cartItems;
    return Scaffold(
      backgroundColor: K.bg,
      appBar: AppBar(
        backgroundColor: K.bg,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: K.glass,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: K.tp,
            ),
          ),
          onPressed: () => Navigator.pop(ctx),
        ),
        title: const Text(
          'My Cart 🛒',
          style: TextStyle(
            color: K.tp,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          if (items.isNotEmpty)
            TextButton(
              onPressed: () {
                cart.clear();
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(
                    content: Text('Cart cleared!'),
                    backgroundColor: K.glass,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: const Text('Clear All', style: TextStyle(color: K.coral)),
            ),
        ],
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🛒', style: TextStyle(fontSize: 72)),
                  const SizedBox(height: 20),
                  const Text(
                    'Your cart is empty',
                    style: TextStyle(
                      color: K.tp,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add something delicious!',
                    style: TextStyle(color: K.ts),
                  ),
                  const SizedBox(height: 28),
                  GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [K.coral, K.gold],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'Explore Menu',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    itemBuilder: (_, i) {
                      final e = items[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: K.glass,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.06),
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              e.key.emoji,
                              style: const TextStyle(fontSize: 38),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    e.key.name,
                                    style: const TextStyle(
                                      color: K.tp,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '₹${e.key.price.toInt()} each',
                                    style: const TextStyle(
                                      color: K.ts,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Qty controls
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => cart.remove(e.key.id),
                                  child: Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: K.card,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: K.coral.withOpacity(0.4),
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.remove_rounded,
                                      color: K.coral,
                                      size: 16,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Text(
                                    '${e.value}',
                                    style: const TextStyle(
                                      color: K.tp,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => cart.add(e.key.id),
                                  child: Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: K.card,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: K.cyan.withOpacity(0.4),
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.add_rounded,
                                      color: K.cyan,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '₹${(e.key.price * e.value).toInt()}',
                              style: const TextStyle(
                                color: K.gold,
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                // ── Checkout
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: K.glass,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    border: Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Subtotal',
                            style: TextStyle(color: K.ts, fontSize: 14),
                          ),
                          const Spacer(),
                          Text(
                            '₹${cart.total.toInt()}',
                            style: const TextStyle(
                              color: K.tp,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Text(
                            'Delivery Fee',
                            style: TextStyle(color: K.ts, fontSize: 14),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: K.cyan.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'FREE',
                              style: TextStyle(
                                color: K.cyan,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Divider(color: Colors.white12),
                      ),
                      Row(
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              color: K.tp,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '₹${cart.total.toInt()}',
                            style: const TextStyle(
                              color: K.gold,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () {
                          cart.clear();
                          showDialog(
                            context: ctx,
                            builder: (_) => AlertDialog(
                              backgroundColor: K.glass,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              content: const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('🎉', style: TextStyle(fontSize: 52)),
                                  SizedBox(height: 12),
                                  Text(
                                    'Order Placed!',
                                    style: TextStyle(
                                      color: K.tp,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Your food is being prepared.\nEstimated delivery: 20 min 🛵',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: K.ts,
                                      fontSize: 13,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(ctx);
                                    Navigator.pop(ctx);
                                  },
                                  child: const Text(
                                    'Track Order →',
                                    style: TextStyle(
                                      color: K.gold,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [K.coral, K.gold],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: K.coral.withOpacity(0.4),
                                blurRadius: 14,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              'Place Order  🚀',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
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

// ═══════════════════════════════════════════════════════════════
//  DRAWER
// ═══════════════════════════════════════════════════════════════
class _Drawer extends StatelessWidget {
  @override
  Widget build(BuildContext ctx) => Drawer(
    backgroundColor: K.card,
    child: Column(
      children: [
        // Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1A0A1F), Color(0xFF0D1A2E)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [K.gold, K.coral]),
                  boxShadow: [
                    BoxShadow(
                      color: K.gold.withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('👤', style: TextStyle(fontSize: 30)),
                ),
              ),
              const SizedBox(height: 14),
              ShaderMask(
                shaderCallback: (b) => const LinearGradient(
                  colors: [K.gold, K.coral],
                ).createShader(b),
                child: const Text(
                  'Foodie Supreme',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'foodie@foodrush.ai',
                style: TextStyle(color: K.ts, fontSize: 12),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [K.purple, K.pink]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '⭐ Premium Member',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _dTile(ctx, Icons.receipt_long_rounded, 'My Orders', K.cyan),
        _dTile(
          ctx,
          Icons.account_balance_wallet_rounded,
          'Wallet ₹2,450',
          K.gold,
        ),
        _dTile(ctx, Icons.local_offer_rounded, 'Coupons & Deals', K.coral),
        _dTile(
          ctx,
          Icons.workspace_premium_rounded,
          'Premium Membership',
          K.purple,
        ),
        _dTile(ctx, Icons.settings_outlined, 'Settings', K.ts),
        _dTile(ctx, Icons.info_outline_rounded, 'About FoodRush AI', K.ts),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'FoodRush AI v2.0',
                style: TextStyle(color: K.tm, fontSize: 11),
              ),
              const SizedBox(height: 4),
              ShaderMask(
                shaderCallback: (b) => const LinearGradient(
                  colors: [K.gold, K.coral],
                ).createShader(b),
                child: const Text(
                  'Smarter. Faster. Tastier.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _dTile(BuildContext ctx, IconData icon, String label, Color color) =>
      ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        title: Text(
          label,
          style: const TextStyle(
            color: K.tp,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: K.tm,
          size: 18,
        ),
        onTap: () {
          Navigator.pop(ctx);
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(
              content: Text('$label — coming soon!'),
              backgroundColor: K.glass,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.all(12),
            ),
          );
        },
      );
}
