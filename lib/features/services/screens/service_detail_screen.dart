import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/service_bloc.dart';
import '../bloc/service_event.dart';
import '../bloc/service_state.dart';
import '../models/service_model.dart';
import '../repository/service_repository.dart';
import '../../cart/bloc/cart_bloc.dart';
import '../../cart/bloc/cart_event.dart';
import '../../cart/bloc/cart_state.dart';
import '../../cart/repository/cart_repository.dart';


class ServiceDetailScreen extends StatefulWidget {
  final String serviceId;

  const ServiceDetailScreen({super.key, required this.serviceId});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  String? _selectedSlotId;
  String? _selectedDate;
  String? _selectedTime;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ServiceBloc(
        serviceRepository: ServiceRepository(),
      )..add(LoadServiceDetail(serviceId: widget.serviceId)),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<ServiceBloc, ServiceState>(
          builder: (context, state) {
            if (state is ServiceLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ServiceError) {
              return Center(child: Text(state.message));
            }

            if (state is ServiceDetailLoaded) {
              return _buildDetail(context, state.service);
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildDetail(BuildContext context, ServiceModel service) {
    // Group slots by date for easier display
    final slotsByDate = <String, List<SlotModel>>{};
    for (final slot in service.slots) {
      slotsByDate.putIfAbsent(slot.date, () => []).add(slot);
    }

    return CustomScrollView(
      slivers: [
        // Image header with back button
        SliverAppBar(
          expandedHeight: 250,
          pinned: true,
          backgroundColor: const Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          flexibleSpace: FlexibleSpaceBar(
            background: Image.network(
              service.image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[200],
              ),
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C63FF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    service.category.toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFF6C63FF),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Title and price
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        service.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      'LKR ${service.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6C63FF),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Duration
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      '${service.duration} minutes',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Description
                Text(
                  service.description,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),

                // Available slots section
                const Text(
                  'Available Slots',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                if (slotsByDate.isEmpty)
                  const Text('No available slots')
                else
                  // Show slots grouped by date
                  ...slotsByDate.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Date header
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            entry.key,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        // Time slots for this date
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.value.map((slot) {
                            final isSelected = _selectedSlotId == slot.id;
                            final isFull = !slot.isAvailable;

                            return GestureDetector(
                              onTap: isFull
                                  ? null // can't tap full slots
                                  : () {
                                      setState(() {
                                        _selectedSlotId = slot.id;
                                        _selectedDate = slot.date;
                                        _selectedTime = slot.time;
                                      });
                                    },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  // Purple if selected, light red if full, white if available
                                  color: isSelected
                                      ? const Color(0xFF6C63FF)
                                      : isFull
                                          ? Colors.red[50]
                                          : Colors.white,
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF6C63FF)
                                        : isFull
                                            ? Colors.red[200]!
                                            : Colors.grey[300]!,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      slot.time,
                                      style: TextStyle(
                                        // White text if selected, red if full, black if available
                                        color: isSelected
                                            ? Colors.white
                                            : isFull
                                                ? Colors.red[300]
                                                : Colors.black87,
                                        fontWeight: FontWeight.w500,
                                        // Strikethrough if full
                                        decoration: isFull
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      isSelected
                                          ? 'Selected'
                                          : isFull
                                              ? 'Full'
                                              : '${slot.capacity - slot.bookedCount} left',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: isSelected
                                            ? Colors.white70
                                            : isFull
                                                ? Colors.red[300]
                                                : Colors.green[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 8),
                      ],
                    );
                  }),

                const SizedBox(height: 16),

                // Add to cart button
                BlocProvider(
                  create: (_) => CartBloc(cartRepository: CartRepository()),
                  child: BlocConsumer<CartBloc, CartState>(
                    listener: (context, state) {
                      if (state is CartItemAdded) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Added to cart!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                      if (state is CartError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed:
                              _selectedSlotId == null || state is CartItemAdding
                                  ? null
                                  : () {
                                      context.read<CartBloc>().add(
                                            AddToCart(
                                              serviceId: service.id,
                                              slotDate: _selectedDate!,
                                              slotTime: _selectedTime!,
                                            ),
                                          );
                                    },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C63FF),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: state is CartItemAdding
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : Text(
                                  _selectedSlotId == null
                                      ? 'Select a slot first'
                                      : 'Add to Cart',
                                  style: const TextStyle(fontSize: 16),
                                ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
