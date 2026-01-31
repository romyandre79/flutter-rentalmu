import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../models/vehicle.dart';
import '../../providers/rental_provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../utils/formatters.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/custom_text_field.dart';
import '../auth/login_screen.dart';

class VehicleDetailsScreen extends StatefulWidget {
  final String vehicleId;

  const VehicleDetailsScreen({super.key, required this.vehicleId});

  @override
  State<VehicleDetailsScreen> createState() => _VehicleDetailsScreenState();
}

class _VehicleDetailsScreenState extends State<VehicleDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  
  DateTime? _pickupDate;
  DateTime? _dropoffDate;
  TimeOfDay _pickupTime = const TimeOfDay(hour: 9, minute: 0);
  bool _withDriver = false;
  bool _isBooking = false;
  bool _bookingComplete = false;
  String _bookingRef = '';

  @override
  void initState() {
    super.initState();
    _prefillUserData();
  }

  void _prefillUserData() {
    final auth = context.read<AuthProvider>();
    if (auth.isAuthenticated && auth.user != null) {
      _nameController.text = auth.user!.fullName;
      _emailController.text = auth.user!.email;
      _phoneController.text = auth.user!.phone ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  int get _days {
    if (_pickupDate == null || _dropoffDate == null) return 1;
    final diff = _dropoffDate!.difference(_pickupDate!).inDays;
    return diff > 0 ? diff : 1;
  }

  int get _driverFee => _withDriver ? 200000 * _days : 0;

  @override
  Widget build(BuildContext context) {
    final rental = context.watch<RentalProvider>();
    final vehicle = rental.getVehicleById(widget.vehicleId);
    final tenant = vehicle != null ? rental.getTenantById(vehicle.tenantId) : null;

    if (vehicle == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: Text('Vehicle not found'),
        ),
      );
    }

    final totalPrice = vehicle.price * _days + _driverFee;

    return Scaffold(
      body: _bookingComplete
          ? _buildBookingComplete()
          : CustomScrollView(
              slivers: [
                // Hero Image
                _buildHeroImage(vehicle, tenant?.name ?? ''),
                
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Vehicle Info Card
                        _buildVehicleInfoCard(vehicle),
                        const SizedBox(height: 20),
                        
                        // Booking Form
                        _buildBookingForm(vehicle, totalPrice),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: _bookingComplete ? null : _buildBottomBar(vehicle, totalPrice),
    );
  }

  Widget _buildHeroImage(Vehicle vehicle, String tenantName) {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: vehicle.image,
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppTheme.slate900.withValues(alpha: 0.8),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vehicle.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  if (tenantName.isNotEmpty)
                    Text(
                      tenantName,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppTheme.primaryLight,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
    );
  }

  Widget _buildVehicleInfoCard(Vehicle vehicle) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rating
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 20),
              const SizedBox(width: 4),
              Text(
                vehicle.rating.toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Description
          Text(
            vehicle.description,
            style: TextStyle(
              color: AppTheme.slate600,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          // Specs
          Row(
            children: [
              _buildSpecItem(Icons.person_outline, '${vehicle.seats} seats'),
              const SizedBox(width: 24),
              _buildSpecItem(Icons.settings_outlined, vehicle.transmissionLabel),
              const SizedBox(width: 24),
              _buildSpecItem(Icons.local_gas_station_outlined, vehicle.fuelLabel),
            ],
          ),
          const SizedBox(height: 20),
          // Features
          const Text(
            'Features',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.slate900,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: vehicle.features.map<Widget>((f) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.slate100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                f,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.slate600,
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: AppTheme.slate500),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: AppTheme.slate600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildBookingForm(Vehicle vehicle, int totalPrice) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Rental Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.slate900,
              ),
            ),
            const SizedBox(height: 20),
            // Dates Row
            Row(
              children: [
                Expanded(
                  child: _buildDateField(
                    label: 'Pickup Date *',
                    value: _pickupDate,
                    onTap: () => _selectDate(isPickup: true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDateField(
                    label: 'Drop-off Date *',
                    value: _dropoffDate,
                    onTap: () => _selectDate(isPickup: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Time Field
            _buildTimeField(),
            const SizedBox(height: 16),
            // With Driver
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.slate50,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: _withDriver,
                    onChanged: (v) => setState(() => _withDriver = v ?? false),
                    activeColor: AppTheme.primary,
                  ),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'With Driver',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.slate900,
                          ),
                        ),
                        Text(
                          '+IDR 200,000/day',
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
            ),
            const SizedBox(height: 20),
            // Contact Fields
            CustomTextField(
              controller: _nameController,
              label: 'Full Name *',
              hint: 'Your full name',
              prefixIcon: Icons.person_outline,
              validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _emailController,
              label: 'Email *',
              hint: 'your@email.com',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _phoneController,
              label: 'Phone',
              hint: '+62 xxx',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime? value,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.slate700,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              border: Border.all(color: AppTheme.slate200),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 18, color: AppTheme.slate400),
                const SizedBox(width: 10),
                Text(
                  value != null ? formatDate(value.toIso8601String()) : 'Select',
                  style: TextStyle(
                    color: value != null ? AppTheme.slate900 : AppTheme.slate400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pickup Time',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.slate700,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _selectTime,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              border: Border.all(color: AppTheme.slate200),
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time, size: 18, color: AppTheme.slate400),
                const SizedBox(width: 10),
                Text(
                  _pickupTime.format(context),
                  style: const TextStyle(color: AppTheme.slate900),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(Vehicle vehicle, int totalPrice) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      color: AppTheme.slate500,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    formatPrice(totalPrice),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  Text(
                    '$_days day(s)${_withDriver ? ' + driver' : ''}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.slate500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: GradientButton(
                text: 'Book Now',
                isLoading: _isBooking,
                onPressed: () => _confirmBooking(vehicle, totalPrice),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingComplete() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.success.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: 40,
                color: AppTheme.success,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Booking Submitted!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.slate900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your booking is pending confirmation from the provider.',
              style: TextStyle(
                color: AppTheme.slate600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.slate50,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Column(
                children: [
                  const Text(
                    'Booking Reference',
                    style: TextStyle(
                      color: AppTheme.slate500,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _bookingRef,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Confirmation will be sent to ${_emailController.text}',
              style: const TextStyle(
                color: AppTheme.slate500,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 32),
            GradientButton(
              text: 'Browse More Vehicles',
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate({required bool isPickup}) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: isPickup 
          ? (_pickupDate ?? now) 
          : (_dropoffDate ?? _pickupDate ?? now),
      firstDate: isPickup ? now : (_pickupDate ?? now),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        if (isPickup) {
          _pickupDate = picked;
          if (_dropoffDate != null && _dropoffDate!.isBefore(picked)) {
            _dropoffDate = null;
          }
        } else {
          _dropoffDate = picked;
        }
      });
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _pickupTime,
    );
    if (picked != null) {
      setState(() => _pickupTime = picked);
    }
  }

  Future<void> _confirmBooking(Vehicle vehicle, int totalPrice) async {
    final auth = context.read<AuthProvider>();
    
    // Check auth
    if (!auth.isAuthenticated) {
      auth.setRedirectUrl('/vehicle/${widget.vehicleId}');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
      return;
    }

    // Validate
    if (_pickupDate == null || _dropoffDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select pickup and drop-off dates')),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isBooking = true);

    final rental = context.read<RentalProvider>();
    final ref = await rental.createBooking(
      vehicleId: widget.vehicleId,
      userId: auth.user!.id,
      tenantId: vehicle.tenantId,
      pickupDate: _pickupDate!.toIso8601String(),
      dropoffDate: _dropoffDate!.toIso8601String(),
      pickupTime: _pickupTime.format(context),
      withDriver: _withDriver,
      totalPrice: totalPrice,
      customerName: _nameController.text,
      customerEmail: _emailController.text,
      customerPhone: _phoneController.text,
    );

    setState(() {
      _isBooking = false;
      _bookingComplete = true;
      _bookingRef = ref;
    });
  }
}
