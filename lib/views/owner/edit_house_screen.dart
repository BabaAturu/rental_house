import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../data/models/house_model.dart';
import '../../viewmodels/house/house_viewmodel.dart';

/// የቤት መረጃዎችን እና ፎቶዎችን ማስተካከያ ፕሮፌሽናል ስክሪን።
///
/// Owners can update their property details, including adding or removing photos.
class EditHouseScreen extends StatefulWidget {
  final HouseModel house;
  const EditHouseScreen({super.key, required this.house});

  @override
  State<EditHouseScreen> createState() => _EditHouseScreenState();
}

class _EditHouseScreenState extends State<EditHouseScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _priceController;
  late TextEditingController _addressController;
  
  final List<String> _existingImageUrls = [];
  final List<XFile> _newImages = [];
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.house.title);
    _descController = TextEditingController(text: widget.house.description);
    _priceController = TextEditingController(text: widget.house.price.toStringAsFixed(0));
    _addressController = TextEditingController(text: widget.house.address);
    _existingImageUrls.addAll(widget.house.imageUrls);
  }

  Future<void> _pickNewImages() async {
    final List<XFile> selected = await _picker.pickMultiImage();
    if (selected.isNotEmpty) {
      setState(() {
        _newImages.addAll(selected);
      });
    }
  }

  void _removeExistingImage(int index) {
    setState(() {
      _existingImageUrls.removeAt(index);
    });
  }

  void _removeNewImage(int index) {
    setState(() {
      _newImages.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final viewModel = context.watch<HouseViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Property'),
        centerTitle: true,
      ),
      body: viewModel.isLoading 
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildPhotoSection(theme),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: 'House Title'),
                    validator: (v) => v!.isEmpty ? 'Please enter a title' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descController,
                    decoration: const InputDecoration(labelText: 'Description'),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _priceController,
                    decoration: const InputDecoration(labelText: 'Price (ETB/mo)', prefixText: 'ETB '),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        // TODO: Handle image uploads (new images to Firebase Storage)
                        // Then merge with existing URLs
                        final updatedHouse = HouseModel(
                          id: widget.house.id,
                          ownerId: widget.house.ownerId,
                          title: _titleController.text,
                          description: _descController.text,
                          address: _addressController.text,
                          price: double.parse(_priceController.text),
                          imageUrls: _existingImageUrls, // + uploaded new URLs
                          bedrooms: widget.house.bedrooms,
                          bathrooms: widget.house.bathrooms,
                          category: widget.house.category,
                          views: widget.house.views,
                          bookingCount: widget.house.bookingCount,
                        );
                        
                        final success = await viewModel.updateHouse(updatedHouse);
                        if (success && mounted) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Listing updated successfully')),
                          );
                        }
                      }
                    },
                    child: const Text('Save Changes'),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildPhotoSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Property Photos', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              // Existing Images from URL
              ..._existingImageUrls.asMap().entries.map((entry) {
                return _imagePreview(
                  image: NetworkImage(entry.value),
                  onRemove: () => _removeExistingImage(entry.key),
                );
              }),
              // New Images from local files
              ..._newImages.asMap().entries.map((entry) {
                return _imagePreview(
                  image: kIsWeb ? NetworkImage(entry.value.path) : FileImage(File(entry.value.path)) as ImageProvider,
                  onRemove: () => _removeNewImage(entry.key),
                );
              }),
              // Add button
              _addPhotoButton(theme),
            ],
          ),
        ),
      ],
    );
  }

  Widget _imagePreview({required ImageProvider image, required VoidCallback onRemove}) {
    return Stack(
      children: [
        Container(
          width: 120,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(image: image, fit: BoxFit.cover),
          ),
        ),
        Positioned(
          top: 4,
          right: 12,
          child: InkWell(
            onTap: onRemove,
            child: const CircleAvatar(
              radius: 12,
              backgroundColor: Colors.red,
              child: Icon(Icons.close, size: 16, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _addPhotoButton(ThemeData theme) {
    return InkWell(
      onTap: _pickNewImages,
      child: Container(
        width: 120,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: theme.colorScheme.primary, style: BorderStyle.none),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_a_photo_outlined, color: theme.colorScheme.primary),
            const Text('Add Photo', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
