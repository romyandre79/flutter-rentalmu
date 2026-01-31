import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/vehicle.dart';
import '../../providers/rental_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/vehicle_card.dart';
import 'vehicle_details_screen.dart';

class VehiclesListScreen extends StatefulWidget {
  const VehiclesListScreen({super.key});

  @override
  State<VehiclesListScreen> createState() => _VehiclesListScreenState();
}

class _VehiclesListScreenState extends State<VehiclesListScreen> {
  final TextEditingController _searchController = TextEditingController();
  VehicleCategory? _selectedCategory;

  final List<Map<String, dynamic>> _categories = [
    {'id': null, 'name': 'All Vehicles', 'icon': Icons.grid_view},
    {'id': VehicleCategory.car, 'name': 'Cars', 'icon': Icons.directions_car},
    {'id': VehicleCategory.motorcycle, 'name': 'Motorcycles', 'icon': Icons.two_wheeler},
    {'id': VehicleCategory.van, 'name': 'Vans', 'icon': Icons.airport_shuttle},
    {'id': VehicleCategory.luxury, 'name': 'Luxury', 'icon': Icons.star},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rental = context.watch<RentalProvider>();
    final filteredVehicles = rental.filterVehicles(
      category: _selectedCategory,
      search: _searchController.text,
    );

    return Scaffold(
      body: Column(
        children: [
          // Search Header
          _buildSearchHeader(),
          
          // Categories
          _buildCategoryChips(),
          
          // Results
          Expanded(
            child: filteredVehicles.isEmpty
                ? _buildEmptyState()
                : _buildVehicleList(filteredVehicles),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.primaryGradient,
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Expanded(
                    child: Text(
                      'Browse Vehicles',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search vehicles...',
                    prefixIcon: const Icon(Icons.search, color: AppTheme.slate400),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: AppTheme.slate400),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: _categories.map((cat) {
            final isSelected = _selectedCategory == cat['id'];
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                selected: isSelected,
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      cat['icon'] as IconData,
                      size: 16,
                      color: isSelected ? Colors.white : AppTheme.slate600,
                    ),
                    const SizedBox(width: 6),
                    Text(cat['name'] as String),
                  ],
                ),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppTheme.slate600,
                  fontWeight: FontWeight.w500,
                ),
                backgroundColor: AppTheme.slate100,
                selectedColor: AppTheme.primary,
                showCheckmark: false,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                onSelected: (selected) {
                  setState(() {
                    _selectedCategory = cat['id'] as VehicleCategory?;
                  });
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildVehicleList(List<Vehicle> vehicles) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: vehicles.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              '${vehicles.length} vehicles found',
              style: const TextStyle(
                color: AppTheme.slate500,
                fontSize: 14,
              ),
            ),
          );
        }
        final vehicle = vehicles[index - 1];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: VehicleCard(
            vehicle: vehicle,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => VehicleDetailsScreen(vehicleId: vehicle.id),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car_outlined,
            size: 80,
            color: AppTheme.slate300,
          ),
          const SizedBox(height: 16),
          const Text(
            'No vehicles found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.slate700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: TextStyle(
              color: AppTheme.slate500,
            ),
          ),
        ],
      ),
    );
  }
}
