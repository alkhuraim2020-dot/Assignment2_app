
import 'package:flutter/material.dart';
import 'registration_screen.dart';

void main() {
  runApp(const AssignmentApp());
}

class AssignmentApp extends StatefulWidget {
  const AssignmentApp({super.key});

  @override
  State<AssignmentApp> createState() => _AssignmentAppState();
}

class _AssignmentAppState extends State<AssignmentApp> {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeData buildTheme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: ThemeData(brightness: brightness)
          .textTheme
          .apply(fontFamily: 'Roboto'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Assignment 2',
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: _themeMode,
      home: DefaultTabController(
        length: 3,
        child: Builder(
          builder: (context) {
            final isDark =
                Theme.of(context).brightness == Brightness.dark;

            return Scaffold(
              appBar: AppBar(
                title: const Text('Flutter Assignment 2'),
                actions: [
                  IconButton(
                    tooltip: 'Switch Theme',
                    icon: Icon(
                      isDark ? Icons.light_mode : Icons.dark_mode,
                    ),
                    onPressed: () {
                      setState(() {
                        _themeMode = isDark
                            ? ThemeMode.light
                            : ThemeMode.dark;
                      });
                    },
                  ),
                ],
                bottom: const TabBar(
                  tabs: [
                    Tab(icon: Icon(Icons.person), text: 'Profile'),
                    Tab(icon: Icon(Icons.storefront), text: 'Catalog'),
                    Tab(icon: Icon(Icons.app_registration),
                        text: 'Registration'),
                  ],
                ),
              ),
              body: const TabBarView(
                children: [
                  ProfileScreen(),
                  CatalogScreen(),
                  RegistrationScreen(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile Card')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: colors.outlineVariant,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withValues(alpha: 0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 48,
                      backgroundColor: colors.primary,
                      child: Icon(
                        Icons.person,
                        size: 52,
                        color: colors.onPrimary,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: colors.tertiary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check,
                          size: 16,
                          color: colors.onTertiary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Ali Abdullah',
                  style: text.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Computer Science Student • Flutter Learner',
                  textAlign: TextAlign.center,
                  style: text.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                _contactRow(
                  context,
                  Icons.email,
                  'ali.student@example.com',
                ),
                const SizedBox(height: 10),
                _contactRow(
                  context,
                  Icons.phone,
                  '+966 50 000 0000',
                ),
                const SizedBox(height: 10),
                _contactRow(
                  context,
                  Icons.location_on,
                  'Najran, Saudi Arabia',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _contactRow(
    BuildContext context,
    IconData icon,
    String value,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class CatalogItem {
  final String title;
  final String subtitle;
  final double price;
  final IconData icon;

  const CatalogItem({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
  });
}

const List<CatalogItem> sampleItems = [
  CatalogItem(title: 'Espresso', subtitle: 'Strong and small', price: 8, icon: Icons.coffee),
  CatalogItem(title: 'Latte', subtitle: 'Milky coffee', price: 12, icon: Icons.local_cafe),
  CatalogItem(title: 'Karak Tea', subtitle: 'Spiced milk tea', price: 5, icon: Icons.emoji_food_beverage),
  CatalogItem(title: 'Chicken Sandwich', subtitle: 'Grilled, with salad', price: 18, icon: Icons.lunch_dining),
  CatalogItem(title: 'Croissant', subtitle: 'Fresh and buttery', price: 9, icon: Icons.bakery_dining),
  CatalogItem(title: 'Chocolate Cake', subtitle: 'One slice', price: 14, icon: Icons.cake),
  CatalogItem(title: 'Ice Cream', subtitle: 'Two scoops', price: 10, icon: Icons.icecream),
  CatalogItem(title: 'Noodle Bowl', subtitle: 'Hot and spicy', price: 22, icon: Icons.ramen_dining),
  CatalogItem(title: 'Pizza Slice', subtitle: 'Margherita', price: 11, icon: Icons.local_pizza),
  CatalogItem(title: 'Fish Plate', subtitle: 'With rice', price: 28, icon: Icons.set_meal),
];

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Catalog')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Text('List View', style: text.titleLarge),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sampleItems.length,
              itemBuilder: (context, index) {
                final item = sampleItems[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Icon(item.icon, color: colors.primary),
                    title: Text(item.title, style: text.titleMedium),
                    subtitle: Text(item.subtitle, style: text.bodyMedium),
                    trailing: Text(
                      '${item.price.toStringAsFixed(0)} SAR',
                      style: text.bodyMedium,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Text('Grid View', style: text.titleLarge),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: sampleItems.map((item) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          size: 28,
                          color: colors.primary,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.price.toStringAsFixed(0)} SAR',
                          style: text.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
