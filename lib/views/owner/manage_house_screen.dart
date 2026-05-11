import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/house/house_viewmodel.dart';
import '../../data/models/house_model.dart';
import '../../routes/app_routes.dart';

class ManageHouseScreen extends StatelessWidget {
  const ManageHouseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final houseViewModel = Provider.of<HouseViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Your Listings", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.blueAccent),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.addHouse),
          ),
        ],
      ),
      body: StreamBuilder<List<HouseModel>>(
        stream: houseViewModel.ownerHouses, // Assuming this exists in ViewModel
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final houses = snapshot.data ?? [];

          if (houses.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.home_work_outlined, size: 100, color: Colors.grey[300]),
                  const SizedBox(height: 24),
                  const Text("You haven't listed any houses yet.", style: TextStyle(fontSize: 18, color: Colors.grey)),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.addHouse),
                    child: const Text("List Your Home"),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: houses.length,
            itemBuilder: (context, index) {
              final house = houses[index];
              return _buildListingCard(context, house, houseViewModel);
            },
          );
        },
      ),
    );
  }

  Widget _buildListingCard(BuildContext context, HouseModel house, HouseViewModel viewModel) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
                child: house.imageUrls.isNotEmpty
                    ? Image.network(house.imageUrls[0], width: 120, height: 120, fit: BoxFit.cover)
                    : Container(width: 120, height: 120, color: Colors.grey[200], child: const Icon(Icons.home)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(house.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text(house.address, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildStat(Icons.visibility_outlined, "${house.views}"),
                        const SizedBox(width: 16),
                        _buildStat(Icons.calendar_today_outlined, "${house.bookingCount}"),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () => _showManagementOptions(context, house, viewModel),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey),
        const SizedBox(width: 4),
        Text(value, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  void _showManagementOptions(BuildContext context, HouseModel house, HouseViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: const Text("Edit Listing"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.editHouse, arguments: house);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: Colors.red),
            title: const Text("Delete Listing", style: TextStyle(color: Colors.red)),
            onTap: () {
              // Confirm and Delete logic
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
