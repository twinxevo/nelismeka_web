import 'package:flutter/material.dart';

class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: Color.fromARGB(255, 209, 234, 250),
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF3498DB),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Our Products',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Premium Nigerian & Cameroon Commodities',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 600,
                child: Text(
                  'We source and export premium Nigerian and Cameroonian agricultural products, including honey, beeswax, cashew nuts, sesame seeds, annatto seeds, wheat, lentils, canola, chickpeas, ginger, hibiscus, kolanut, palm oil, palm kernel oil, cocoa, bitter kola, shea butter, and many more high-quality produce items.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 60),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 1200) {
                    return _ProductGrid(crossAxisCount: 4);
                  } else if (constraints.maxWidth > 900) {
                    return _ProductGrid(crossAxisCount: 2);
                  } else {
                    return _ProductGrid(crossAxisCount: 1);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  final int crossAxisCount;

  const _ProductGrid({required this.crossAxisCount});

  @override
  Widget build(BuildContext context) {
    final products = [
      Product(
        name: 'Cashew Nuts',
        description:
            'Premium-grade cashew nuts with excellent kernel quality, ideal for international buyers looking for a reliable source of clean, well-processed nuts.',
        icon: Icons.grain,
        imagePath: 'assets/CashewNuts.png',
      ),
      Product(
        name: 'Beeswax & Honey',
        description:
            'Pure, unadulterated honey paired with high-quality, naturally filtered beeswax. Both are sourced from trusted Nigerian & Cameroon beekeepers and valued by international buyers for their freshness, rich aroma, natural purity, and wide range of health, culinary, and cosmetic benefits.',
        icon: Icons.oil_barrel_outlined,
        imagePath: 'assets/Beeswax_Honey.jpg',
      ),
      Product(
        name: 'Sesame Seeds',
        description:
            'Premium sesame seeds known for their clean appearance, and strong aroma. Ideal for global buyers needing reliable seeds for tahini production, oil pressing, seasoning, and a wide range of food applications.',
        icon: Icons.grain_outlined,
        imagePath: 'assets/sesame_seeds.png',
      ),
      Product(
        name: 'Annatto Seeds',
        description:
            'Top-grade annatto seeds with consistent color and quality, perfect for international buyers using natural pigments in food, beverages, cosmetics, and other industrial applications.',
        icon: Icons.grain_sharp,
        imagePath: 'assets/annatto_seeds.png',
      ),
      Product(
        name: 'Wheat',
        description:
            'Versatile, ancient grain fundamental to global food systems, offering significant nutrition.',
        icon: Icons.grain_sharp,
        imagePath: 'assets/wheat.jpg',
      ),
      Product(
        name: 'Lentils',
        description:
            'Excellent source of plant-based protein, fiber, iron, folate, potassium, and B vitamins, with low fat and sodium.',
        icon: Icons.grain_sharp,
        imagePath: 'assets/lentils.jpg',
      ),
      Product(
        name: 'Canola',
        description:
            'An oilseed crop from the Brassica plant family (related to mustard, broccoli, and cabbage).',
        icon: Icons.grain_sharp,
        imagePath: 'assets/Canola.jpg',
      ),
      Product(
        name: 'Kola Nut',
        description:
            'Caffeine-rich seed of the African kola tree, prized in West African cultures for its stimulant effects.',
        icon: Icons.grain_sharp,
        imagePath: 'assets/Kolanut.jpg',
      ),
      Product(
        name: 'Palm Oil',
        description:
            'Versatile, widely-used edible vegetable oil extracted from the fruit of the oil palm tree, known for its use in almost half of supermarket products, from food (pizza, chocolate, margarine) to cosmetics (shampoo, lipstick) and biofuels, valued for its stability and texture.',
        icon: Icons.oil_barrel_outlined,
        imagePath: 'assets/palmoil.jpg',
      ),
      Product(
        name: 'Palm Kernel Oil',
        description:
            '(PKO) Versatile tropical oil from the Elaeis guineensis palm\'s seeds, distinct from palm oil, rich in lauric acid.',
        icon: Icons.oil_barrel_outlined,
        imagePath: 'assets/PalmKernelOil.jpg',
      ),
      Product(
        name: 'Bitter Kola',
        description:
            'Multipurpose flowering tree native to the tropical rainforests of Central and West Africa. Often called a "wonder plant," almost every part of the tree—including the seeds, bark, and leaves—is used in traditional medicine to treat a broad range of ailments.',
        icon: Icons.grain_sharp,
        imagePath: 'assets/BitterKola.jpg',
      ),
      Product(
        name: 'Shea Butter',
        description:
            'Creamy fat from African shea tree nuts, rich in vitamins & fatty acids, used widely in cosmetics for moisturizing dry skin, reducing inflammation (like eczema), and in African cooking as a cooking fat/cocoa butter substitute, known for hydrating skin, fighting fine lines, and being safe for most people, including those with nut allergies.',
        icon: Icons.oil_barrel_outlined,
        imagePath: 'assets/Sheabutter.jpeg',
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 30,
        mainAxisSpacing: 30,
        childAspectRatio: 0.8,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(product: products[index]);
      },
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            // Worked on
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.asset(
                  product.imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150,
                      color: Colors.grey[200],
                      child: Icon(
                        product.icon,
                        size: 60,
                        color: Colors.grey[400],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(product.icon, color: const Color(0xFF3498DB), size: 24),
                  const SizedBox(height: 10),
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C3E50),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Text(
                      product.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        height: 1.4,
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
}

class Product {
  final String name;
  final String description;
  final IconData icon;
  final String imagePath;

  Product({
    required this.name,
    required this.description,
    required this.icon,
    required this.imagePath,
  });
}
