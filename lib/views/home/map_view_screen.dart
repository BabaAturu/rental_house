import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../data/models/house_model.dart';
import '../../viewmodels/house/house_viewmodel.dart';
import '../../routes/app_routes.dart';

class MapViewScreen extends StatefulWidget {
  const MapViewScreen({super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  late GoogleMapController _mapController;
  final LatLng _initialCenter = const LatLng(9.0300, 38.7400); // Addis Ababa Center

  @override
  Widget build(BuildContext context) {
    final houseViewModel = Provider.of<HouseViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Explore on Map"),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: StreamBuilder<List<HouseModel>>(
        stream: houseViewModel.houses,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final houses = snapshot.data!;
          Set<Marker> markers = houses
              .where((h) => h.latitude != null && h.longitude != null)
              .map((h) => Marker(
                    markerId: MarkerId(h.id),
                    position: LatLng(h.latitude!, h.longitude!),
                    infoWindow: InfoWindow(
                      title: h.title,
                      snippet: "${h.price} ETB / month",
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.houseDetail,
                        arguments: h,
                      ),
                    ),
                    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                  ))
              .toSet();

          return GoogleMap(
            initialCameraPosition: CameraPosition(target: _initialCenter, zoom: 12),
            markers: markers,
            onMapCreated: (controller) => _mapController = controller,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
          );
        },
      ),
    );
  }
}
