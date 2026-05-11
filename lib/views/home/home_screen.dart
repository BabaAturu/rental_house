import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../l10n/app_localizations.dart';
import '../../routes/app_routes.dart';
import '../../viewmodels/house/house_viewmodel.dart';
import '../../viewmodels/house/favorite_viewmodel.dart';
import '../../data/models/house_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final houseViewModel = Provider.of<HouseViewModel>(context);

    // Initialize selectedCategory with 'All' localized if it's the first time
    if (selectedCategory == 'All') {
      selectedCategory = l10n.all;
    }

    final categories = [
      {'name': l10n.all, 'icon': Icons.house_outlined, 'activeIcon': Icons.house},
      {'name': l10n.apartment, 'icon': Icons.apartment_outlined, 'activeIcon': Icons.apartment},
      {'name': l10n.villa, 'icon': Icons.vignette_outlined, 'activeIcon': Icons.vignette},
      {'name': l10n.studio, 'icon': Icons.room_outlined, 'activeIcon': Icons.room},
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 1. Modern Floating Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: Colors.blueAccent),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.searchHint,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                                Text(
                                  "Anywhere • Any week",
                                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.tune),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),

            // 2. Airbnb Style Category Selector
            Container(
              height: 80,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedCategory == categories[index]['name'];
                  return GestureDetector(
                    onTap: () => setState(() => selectedCategory = categories[index]['name'] as String),
                    child: Container(
                      margin: const EdgeInsets.only(right: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            (isSelected ? categories[index]['activeIcon'] : categories[index]['icon']) as IconData,
                            color: isSelected ? theme.colorScheme.primary : Colors.grey[600],
                            size: 28,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            categories[index]['name'] as String,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                              color: isSelected ? theme.colorScheme.primary : Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 4),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            height: 2,
                            width: isSelected ? 30 : 0,
                            color: theme.colorScheme.primary,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // 3. House List
            Expanded(
              child: StreamBuilder<List<HouseModel>>(
                stream: houseViewModel.houses,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return _buildShimmerLoading();
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(child: Text(l10n.noHousesFoundMatching));
                  }

                  final filteredHouses = selectedCategory == l10n.all
                      ? snapshot.data!
                      : snapshot.data!.where((h) => h.category == selectedCategory).toList();

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: filteredHouses.length,
                    itemBuilder: (context, index) {
                      final house = filteredHouses[index];
                      return _buildModernHouseCard(context, house);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.mapView),
        backgroundColor: Colors.black,
        label: Row(
          children: const [
            Text("Show map", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(width: 8),
            Icon(Icons.map_outlined, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildModernHouseCard(BuildContext context, HouseModel house) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.houseDetail,
        arguments: house,
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: house.id,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: AspectRatio(
                      aspectRatio: 1.1,
                      child: house.imageUrls.isNotEmpty
                          ? Image.network(
                              house.imageUrls[0],
                              fit: BoxFit.cover,
                            )
                          : Container(color: Colors.grey[300], child: const Icon(Icons.home, size: 50)),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Consumer<FavoriteViewModel>(
                    builder: (context, favoriteVM, child) {
                      final isFav = favoriteVM.isFavorite(house);
                      return GestureDetector(
                        onTap: () => favoriteVM.toggleFavorite(house),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.red : Colors.white,
                          size: 28,
                          shadows: [Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 10)],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        house.title,
                        style: theme.textTheme.titleLarge?.copyWith(fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        house.address,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Available now",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 6),
                      RichText(
                        text: TextSpan(
                          style: DefaultTextStyle.of(context).style,
                          children: [
                            TextSpan(
                              text: "${house.price} ETB ",
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const TextSpan(text: "month"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: const [
                    Icon(Icons.star, size: 16),
                    SizedBox(width: 4),
                    Text("4.92", style: TextStyle(fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 2,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              ),
              const SizedBox(height: 12),
              Container(height: 20, width: 200, color: Colors.white),
              const SizedBox(height: 8),
              Container(height: 15, width: 150, color: Colors.white),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}
