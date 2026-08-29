import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

// Colores base del diseño (verde tipo "GreenLife")
const Color kGreenDark = Color(0xFF1B5E20);
const Color kGreenMain = Color(0xFF2E7D32);
const Color kGreenLight = Color(0xFFE8F5E9);
const Color kGreyText = Color(0xFF757575);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GreenLife',
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              _buildHeader(),
              const SizedBox(height: 16),
              _buildSearchBar(),
              const SizedBox(height: 16),
              _buildBanner(),
              const SizedBox(height: 24),
              _buildSectionTitle('Categorías'),
              const SizedBox(height: 12),
              _buildCategories(),
              const SizedBox(height: 24),
              _buildSectionTitle('Recomendadas para ti'),
              const SizedBox(height: 12),
              _buildProductList(),
              const SizedBox(height: 24),
              _buildBenefits(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. ENCABEZADO: menú + logo/título + notificaciones
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.menu, size: 28),
        Column(
          children: [
            Row(
              children: const [
                Icon(Icons.eco, color: kGreenMain, size: 26),
                SizedBox(width: 6),
                Text(
                  'GreenLife',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: kGreenDark,
                  ),
                ),
              ],
            ),
            const Text(
              'Plantas que enamoran',
              style: TextStyle(fontSize: 12, color: kGreyText),
            ),
          ],
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.notifications_none, size: 28),
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: kGreenMain,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 2. BARRA DE BÚSQUEDA (decorativa, sin lógica)
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.grey.shade500),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Buscar plantas, macetas y más...',
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ),
          Icon(Icons.tune, color: Colors.grey.shade600),
        ],
      ),
    );
  }

  // 3. BANNER "Nueva colección"
  Widget _buildBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kGreenLight,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nueva colección',
                  style: TextStyle(
                    color: kGreenMain,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Llena tu hogar\nde vida',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: kGreenDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Descubre nuestras nuevas\nplantas de interior.',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kGreenMain,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Ver colección'),
                ),
                const SizedBox(height: 12),
                _buildCarouselDots(),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.local_florist, size: 90, color: kGreenMain),
        ],
      ),
    );
  }

  Widget _buildCarouselDots() {
    return Row(
      children: List.generate(3, (i) {
        return Container(
          margin: const EdgeInsets.only(right: 6),
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: i == 0 ? kGreenMain : Colors.grey.shade400,
          ),
        );
      }),
    );
  }

  // Título de sección + "Ver todas"
  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Text(
          'Ver todas',
          style: TextStyle(color: kGreenMain, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // 4. CATEGORÍAS (fila horizontal)
  Widget _buildCategories() {
    final categories = [
      {'icon': Icons.local_florist, 'label': 'Interior'},
      {'icon': Icons.park, 'label': 'Exterior'},
      {'icon': Icons.grass, 'label': 'Suculentas'},
      {'icon': Icons.yard, 'label': 'Macetas'},
      {'icon': Icons.construction, 'label': 'Accesorios'},
    ];

    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: kGreenLight,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(cat['icon'] as IconData, color: kGreenMain),
              ),
              const SizedBox(height: 6),
              Text(cat['label'] as String, style: const TextStyle(fontSize: 12)),
            ],
          );
        },
      ),
    );
  }

  // 5. TARJETAS DE PRODUCTO
  Widget _buildProductList() {
    final products = [
      {
        'name': 'Monstera Deliciosa',
        'subtitle': 'Planta de interior',
        'price': 'C\$ 450.00',
      },
      {
        'name': 'Lengua de Suegra',
        'subtitle': 'Planta de interior',
        'price': 'C\$ 350.00',
      },
      {
        'name': 'Echeveria Elegans',
        'subtitle': 'Suculenta',
        'price': 'C\$ 250.00',
      },
    ];

    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final p = products[index];
          return _ProductCard(
            name: p['name']!,
            subtitle: p['subtitle']!,
            price: p['price']!,
          );
        },
      ),
    );
  }

  // 6. FILA DE BENEFICIOS
  Widget _buildBenefits() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: kGreenLight,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _BenefitItem(
            icon: Icons.verified_user_outlined,
            title: 'Pago seguro',
            subtitle: 'Tus compras\nprotegidas',
          ),
          _BenefitItem(
            icon: Icons.local_shipping_outlined,
            title: 'Envíos rápidos',
            subtitle: 'Recibe en 24-48h\nen Managua',
          ),
          _BenefitItem(
            icon: Icons.headset_mic_outlined,
            title: 'Soporte 24/7',
            subtitle: 'Estamos para\nayudarte',
          ),
        ],
      ),
    );
  }

  // 7. BARRA DE NAVEGACIÓN INFERIOR
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: kGreenMain,
      unselectedItemColor: Colors.grey,
      currentIndex: 0,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Inicio',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_outlined),
          label: 'Categorías',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          label: 'Favoritos',
        ),
        BottomNavigationBarItem(
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.shopping_cart_outlined),
              Positioned(
                right: -6,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: kGreenMain,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                  child: const Text(
                    '2',
                    style: TextStyle(color: Colors.white, fontSize: 9),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          label: 'Carrito',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Perfil',
        ),
      ],
    );
  }
}

// Widget separado para cada tarjeta de producto
class _ProductCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final String price;

  const _ProductCard({
    required this.name,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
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
          Stack(
            children: [
              Container(
                height: 90,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: kGreenLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.eco, size: 40, color: kGreenMain),
              ),
              const Positioned(
                right: 4,
                top: 4,
                child: Icon(Icons.favorite_border, size: 18, color: kGreyText),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 4),
          Text(
            price,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart_outlined, size: 14),
              label: const Text('Agregar', style: TextStyle(fontSize: 12)),
              style: ElevatedButton.styleFrom(
                backgroundColor: kGreenLight,
                foregroundColor: kGreenDark,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget separado para cada ítem de beneficio
class _BenefitItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: kGreenMain),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
            textAlign: TextAlign.center,
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 9, color: kGreyText),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
