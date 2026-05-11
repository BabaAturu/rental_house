import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../data/models/house_model.dart';
import '../../data/repositories/chat_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/review_repository.dart';
import '../../data/models/review_model.dart';
import '../../routes/app_routes.dart';
import 'chat_screen.dart';

class HouseDetailScreen extends StatefulWidget {
  final HouseModel house;
  const HouseDetailScreen({super.key, required this.house});

  @override
  State<HouseDetailScreen> createState() => _HouseDetailScreenState();
}

class _HouseDetailScreenState extends State<HouseDetailScreen> {
  final PageController _pageController = PageController();
  DateTimeRange? _selectedDateRange;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (_pageController.page != null) {
        setState(() {
          _currentPage = _pageController.page!.round();
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _selectDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDateRange: _selectedDateRange,
    );
    if (picked != null) {
      setState(() => _selectedDateRange = picked);
    }
  }

  void _startChat() async {
    final authRepo = context.read<AuthRepository>();
    final chatRepo = context.read<ChatRepository>();
    
    if (authRepo.currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please login to chat")));
      return;
    }

    final roomId = await chatRepo.getOrCreateChatRoom(
      authRepo.currentUser!.uid,
      widget.house.ownerId,
      widget.house.id,
    );

    if (mounted) {
      Navigator.pushNamed(context, AppRoutes.chatRoom, arguments: {
        'roomId': roomId,
        'receiverName': "House Owner",
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final reviewRepo = context.read<ReviewRepository>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: widget.house.imageUrls.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => _showFullScreenImage(context, index),
                        child: Image.network(
                          widget.house.imageUrls[index], 
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: Colors.grey[300],
                            child: const Icon(Icons.broken_image, size: 50),
                          ),
                        ),
                      );
                    },
                  ),
                  // Custom Indicator replacement for SmoothPageIndicator
                  if (widget.house.imageUrls.length > 1)
                    Positioned(
                      bottom: 20,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          widget.house.imageUrls.length,
                          (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentPage == index ? 12 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _currentPage == index ? Colors.white : Colors.white54,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.house.title, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(widget.house.address, style: const TextStyle(fontSize: 16, decoration: TextDecoration.underline)),
                  
                  const Divider(height: 40),
                  
                  // Amenities Section
                  Text("What this place offers", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  if (widget.house.amenities.isEmpty)
                    const Text("No specific amenities listed")
                  else
                    ...widget.house.amenities.take(4).map((amenity) => _buildAmenityRow(_getIconForAmenity(amenity), amenity)),
                  
                  if (widget.house.amenities.length > 4)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: OutlinedButton(
                        onPressed: () => _showAllAmenities(context),
                        child: Text("Show all ${widget.house.amenities.length} amenities"),
                      ),
                    ),

                  const Divider(height: 40),

                  // Reviews
                  StreamBuilder<List<ReviewModel>>(
                    stream: reviewRepo.getHouseReviews(widget.house.id),
                    builder: (context, snapshot) {
                      final reviews = snapshot.data ?? [];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Reviews (${reviews.length})", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          if (reviews.isEmpty)
                            const Text("No reviews yet.")
                          else
                            ...reviews.take(2).map((r) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(r.userName),
                              subtitle: Text(r.comment),
                              leading: const CircleAvatar(child: Icon(Icons.person)),
                            )),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white, 
          border: Border(top: BorderSide(color: Colors.grey[200]!)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))
          ]
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${widget.house.price} ETB / month", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const Text("Available now", style: TextStyle(decoration: TextDecoration.underline, fontSize: 12)),
              ],
            ),
            Row(
              children: [
                IconButton(
                  onPressed: _startChat,
                  icon: const Icon(Icons.chat_bubble_outline),
                  style: IconButton.styleFrom(side: BorderSide(color: Colors.grey[300]!)),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    if (_selectedDateRange == null) {
                      _selectDateRange(context);
                    } else {
                      Navigator.pushNamed(context, AppRoutes.bookingSummary, arguments: {
                        'house': widget.house,
                        'selectedDates': _selectedDateRange,
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: theme.colorScheme.primary, minimumSize: const Size(120, 50)),
                  child: Text(_selectedDateRange == null ? "Pick Dates" : "Book Now"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmenityRow(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 24, color: Colors.black87),
          const SizedBox(width: 16),
          Text(label, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  IconData _getIconForAmenity(String amenity) {
    switch (amenity.toLowerCase()) {
      case 'wifi': return Icons.wifi;
      case 'kitchen': return Icons.kitchen;
      case 'parking': return Icons.local_parking;
      default: return Icons.check_circle_outline;
    }
  }

  void _showAllAmenities(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        builder: (_, controller) => Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            controller: controller,
            children: [
              const Text("What this place offers", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ...widget.house.amenities.map((a) => _buildAmenityRow(_getIconForAmenity(a), a)),
            ],
          ),
        ),
      ),
    );
  }

  void _showFullScreenImage(BuildContext context, int initialIndex) {
    showDialog(
      context: context,
      builder: (context) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(backgroundColor: Colors.black, iconTheme: const IconThemeData(color: Colors.white)),
        body: PageView.builder(
          itemCount: widget.house.imageUrls.length,
          controller: PageController(initialPage: initialIndex),
          itemBuilder: (context, index) => InteractiveViewer(
            child: Image.network(widget.house.imageUrls[index], fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}
