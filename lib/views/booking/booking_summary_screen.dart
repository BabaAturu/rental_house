import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/house_model.dart';
import '../../data/models/booking_model.dart';
import '../../viewmodels/booking/booking_viewmodel.dart';
import '../../data/repositories/auth_repository.dart';
import '../../routes/app_routes.dart';

class BookingSummaryScreen extends StatefulWidget {
  final HouseModel house;
  final DateTimeRange selectedDates;

  const BookingSummaryScreen({
    super.key,
    required this.house,
    required this.selectedDates,
  });

  @override
  State<BookingSummaryScreen> createState() => _BookingSummaryScreenState();
}

class _BookingSummaryScreenState extends State<BookingSummaryScreen> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nights = widget.selectedDates.duration.inDays;
    final totalPrice = widget.house.price * (nights / 30);
    final bookingVM = context.read<BookingViewModel>();
    final authRepo = context.read<AuthRepository>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirm and pay"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // House Summary Card
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    widget.house.imageUrls[0],
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.house.category, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      Text(widget.house.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14),
                          Text(" 4.92", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          Text(" (28 reviews)", style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const Divider(height: 40),
            
            Text("Your trip", style: theme.textTheme.titleLarge),
            const SizedBox(height: 20),
            _buildDetailRow("Dates", "${widget.selectedDates.start.day} - ${widget.selectedDates.end.day} ${_getMonthName(widget.selectedDates.start.month)}"),
            const SizedBox(height: 16),
            _buildDetailRow("Guests", "1 guest"),
            
            const Divider(height: 40),
            
            Text("Price details", style: theme.textTheme.titleLarge),
            const SizedBox(height: 20),
            _buildPriceRow("${widget.house.price.round()} ETB x ${nights} nights", "${totalPrice.round()} ETB"),
            const SizedBox(height: 12),
            _buildPriceRow("Service fee", "0 ETB"),
            const Divider(height: 32),
            _buildPriceRow("Total (ETB)", "${totalPrice.round()} ETB", isTotal: true),
            
            const SizedBox(height: 40),
            
            if (_isProcessing)
              const Center(child: CircularProgressIndicator())
            else
              ElevatedButton(
                onPressed: () async {
                  setState(() => _isProcessing = true);
                  
                  final user = authRepo.currentUser;
                  if (user == null) return;

                  final booking = BookingModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    houseId: widget.house.id,
                    renterId: user.uid,
                    ownerId: widget.house.ownerId,
                    checkInDate: widget.selectedDates.start,
                    checkOutDate: widget.selectedDates.end,
                    totalPrice: totalPrice,
                    status: 'confirmed',
                  );

                  final success = await bookingVM.createBooking(booking);
                  
                  if (mounted) {
                    setState(() => _isProcessing = false);
                    if (success) {
                      _showSuccessDialog(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(bookingVM.errorMessage ?? "Booking failed")),
                      );
                    }
                  }
                },
                child: const Text("Confirm and Pay"),
              ),
          ],
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Icon(Icons.check_circle, color: Colors.green, size: 64),
        content: const Text(
          "Your booking has been confirmed! You can see your trip details in the 'Trips' tab.",
          textAlign: TextAlign.center,
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back from summary
              Navigator.of(context).pop(); // Go back from detail
            },
            child: const Text("Awesome!"),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(value, style: TextStyle(color: Colors.grey[600])),
          ],
        ),
        const Text("Edit", style: TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 18 : 16)),
        Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 18 : 16)),
      ],
    );
  }

  String _getMonthName(int month) {
    const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return months[month - 1];
  }
}
