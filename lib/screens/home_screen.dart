import 'package:flutter/material.dart';
import '../datas/products.dart';
import '../widgets/productCard.dart';
import '../utils/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _contentAnimationController;
  late AnimationController _imageAnimationController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideUpAnimation;
  late Animation<double> _scaleAnimation;

  String _selectedCategory = 'All';
  List<Product> _filteredProducts = sampleProducts;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _contentAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _imageAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentAnimationController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeInOut),
      ),
    );

    _slideUpAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _contentAnimationController,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic),
          ),
        );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _imageAnimationController,
        curve: Curves.elasticOut,
      ),
    );

    // Start with initial content visible
    _contentAnimationController.forward();
    _imageAnimationController.forward();
  }

  void _filterProducts(String category) async {
    if (_isAnimating) return;

    setState(() {
      _isAnimating = true;
    });

    await _contentAnimationController.reverse();

    setState(() {
      _selectedCategory = category;
      if (category == 'All') {
        _filteredProducts = sampleProducts;
      } else {
        _filteredProducts = getProductsByCategory(category);
      }
    });

    _imageAnimationController.reset();
    _imageAnimationController.forward();

    await Future.delayed(const Duration(milliseconds: 200));
    await _contentAnimationController.forward();

    setState(() {
      _isAnimating = false;
    });
  }

  @override
  void dispose() {
    _contentAnimationController.dispose();
    _imageAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar with Logo and Icons
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.storefront,
                      color: MyAppColors.primaryColor,
                      size: 24,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.search,
                          color: Colors.white,
                          size: 28,
                        ),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.shopping_bag_outlined,
                          color: Colors.white,
                          size: 28,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: _filteredProducts.isEmpty
                  ? const Center(
                      child: Text(
                        'No products found',
                        style: TextStyle(fontSize: 18, color: Colors.white70),
                      ),
                    )
                  : AnimatedBuilder(
                      animation: _contentAnimationController,
                      builder: (context, child) {
                        return SlideTransition(
                          position: _slideUpAnimation,
                          child: FadeTransition(
                            opacity: _fadeAnimation,
                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: AnimatedBuilder(
                                animation: _imageAnimationController,
                                builder: (context, child) {
                                  return ScaleTransition(
                                    scale: _scaleAnimation,
                                    child: ProductCard(
                                      products:
                                          _filteredProducts, // Pass all products
                                      onTap: () {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text('Product tapped!'),
                                            backgroundColor:
                                                MyAppColors.accentColor,
                                            duration: const Duration(
                                              seconds: 2,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
