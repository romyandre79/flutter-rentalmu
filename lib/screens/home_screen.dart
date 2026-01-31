import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/rental_provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/vehicle_card.dart';
import '../widgets/stat_card.dart';
import 'vehicles/vehicles_list_screen.dart';
import 'vehicles/vehicle_details_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rental = context.watch<RentalProvider>();
    final auth = context.watch<AuthProvider>();
    final featuredVehicles = rental.vehicles.take(4).toList();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            _buildHeroSection(context),
            
            // Stats Section
            _buildStatsSection(),
            
            // Featured Vehicles
            _buildFeaturedSection(context, featuredVehicles),
            
            // Why Choose Us
            _buildWhyChooseSection(),
            
            // Partner CTA
            _buildPartnerCTA(context, auth),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.heroGradient,
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: Column(
            children: [
              // Logo
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.directions_car,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        TextSpan(
                          text: 'Rental',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: 'mu',
                          style: TextStyle(color: AppTheme.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Title
              const Text(
                'Find Your Perfect Ride',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Rent cars, motorcycles, and vans from trusted local providers across Indonesia',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Search Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Location
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppTheme.slate50,
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        border: Border.all(color: AppTheme.slate200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: AppTheme.slate400, size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Where do you want to rent?',
                              style: TextStyle(
                                color: AppTheme.slate400,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Dates
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: AppTheme.slate50,
                              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                              border: Border.all(color: AppTheme.slate200),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today_outlined, color: AppTheme.slate400, size: 18),
                                const SizedBox(width: 10),
                                Text(
                                  'Pickup',
                                  style: TextStyle(color: AppTheme.slate400, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: BoxDecoration(
                              color: AppTheme.slate50,
                              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                              border: Border.all(color: AppTheme.slate200),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today_outlined, color: AppTheme.slate400, size: 18),
                                const SizedBox(width: 10),
                                Text(
                                  'Drop-off',
                                  style: TextStyle(color: AppTheme.slate400, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Search Button
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                          boxShadow: AppTheme.buttonShadow,
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const VehiclesListScreen(),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search, color: Colors.white, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Search Vehicles',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: const Row(
        children: [
          Expanded(child: MiniStatCard(icon: Icons.directions_car, value: '500+', label: 'Vehicles')),
          Expanded(child: MiniStatCard(icon: Icons.people_outline, value: '10K+', label: 'Customers')),
          Expanded(child: MiniStatCard(icon: Icons.store_outlined, value: '50+', label: 'Partners')),
          Expanded(child: MiniStatCard(icon: Icons.star_outline, value: '4.8', label: 'Rating')),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection(BuildContext context, List vehicles) {
    return Container(
      color: AppTheme.slate50,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Featured Vehicles',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.slate900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Popular picks from our partners',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.slate500,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const VehiclesListScreen()),
                  );
                },
                child: const Row(
                  children: [
                    Text('View All'),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...vehicles.map((vehicle) => Padding(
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
          )),
        ],
      ),
    );
  }

  Widget _buildWhyChooseSection() {
    return Container(
      color: AppTheme.slate50,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      child: Column(
        children: [
          const Text(
            'Why Choose Rentalmu?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.slate900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'The best way to rent vehicles in Indonesia',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.slate500,
            ),
          ),
          const SizedBox(height: 24),
          _buildFeatureCard(
            Icons.verified_user,
            AppTheme.success,
            'Trusted Partners',
            'All rental providers are verified and reviewed by real customers',
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            Icons.wallet,
            AppTheme.primary,
            'Best Prices',
            'Compare prices from multiple providers and find the best deal',
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            Icons.headset_mic,
            AppTheme.vanColor,
            '24/7 Support',
            'Our customer support team is always ready to help',
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, Color color, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.slate900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.slate500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPartnerCTA(BuildContext context, AuthProvider auth) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.darkGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
      ),
      child: Column(
        children: [
          const Text(
            'Own a Rental Business?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Join Rentalmu and reach thousands of customers. Easy setup, no hidden fees.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                // Would navigate to tenant registration
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please download Rentalmu Tenant app to register as a partner'),
                  ),
                );
              },
              icon: const Icon(Icons.store),
              label: const Text('Become a Partner'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
