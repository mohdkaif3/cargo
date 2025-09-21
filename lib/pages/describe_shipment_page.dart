import 'dart:ui';
import 'package:cargo/components/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../components/custom_appbar.dart';
import '../components/custom_button.dart';
import '../components/my_textfield.dart';

class DescribeShipmentPage extends StatefulWidget {
  // Accept full address info from previous page
  final Map<String, dynamic> fromAddress;
  final Map<String, dynamic> toAddress;

  const DescribeShipmentPage({
    super.key,
    required this.fromAddress,
    required this.toAddress,
  });

  @override
  State<DescribeShipmentPage> createState() => _DescribeShipmentPageState();
}

class _DescribeShipmentPageState extends State<DescribeShipmentPage> {
  final qtyController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();
  final lengthController = TextEditingController();
  final widthController = TextEditingController();

  @override
  void dispose() {
    qtyController.dispose();
    weightController.dispose();
    heightController.dispose();
    lengthController.dispose();
    widthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = GoogleFonts.poppins(
      fontWeight: FontWeight.w500,
      fontSize: 16,
      color: Colors.black87,
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(
        title: 'Cargo',
        showBackButton: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFf5f7fa), Color(0xFFc3cfe2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                const SizedBox(height: 55),
                Row(
                  children: [
                    Expanded(
                      child: _buildAddressCard(
                        title: "From",
                        address: widget.fromAddress,
                        color: const Color(0xFF5C6BC0),
                        icon: Icons.place,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildAddressCard(
                        title: "To",
                        address: widget.toAddress,
                        color: const Color(0xFFEF5350),
                        icon: Icons.location_on,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Shipment Details Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            GradientText(
                              "Describe Your Shipment",
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Enter package details for accurate pricing",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Quantity
                      Text("Quantity", style: labelStyle),
                      const SizedBox(height: 8),
                      MyTextField(
                        hintText: "Number of items",
                        controller: qtyController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.inventory_2_outlined,
                      ),
                      const SizedBox(height: 20),

                      // Weight
                      Text("Weight", style: labelStyle),
                      const SizedBox(height: 8),
                      MyTextField(
                        hintText: "Weight in kilograms",
                        controller: weightController,
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        prefixIcon: Icons.fitness_center_outlined,
                      ),
                      const SizedBox(height: 20),

                      // Dimensions
                      Text("Dimensions (cm)", style: labelStyle),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Height", style: GoogleFonts.poppins(fontSize: 14)),
                                const SizedBox(height: 4),
                                MyTextField(
                                  hintText: "H",
                                  controller: heightController,
                                  keyboardType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Length", style: GoogleFonts.poppins(fontSize: 14)),
                                const SizedBox(height: 4),
                                MyTextField(
                                  hintText: "L",
                                  controller: lengthController,
                                  keyboardType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Width", style: GoogleFonts.poppins(fontSize: 14)),
                                const SizedBox(height: 4),
                                MyTextField(
                                  hintText: "W",
                                  controller: widthController,
                                  keyboardType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Check Button
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          onPressed: () {
                            // Validate all parcel inputs
                            if (qtyController.text.isEmpty ||
                                weightController.text.isEmpty ||
                                heightController.text.isEmpty ||
                                lengthController.text.isEmpty ||
                                widthController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text("Please fill all shipment fields"),
                                  backgroundColor: Colors.red.shade400,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              );
                              return;
                            }

                            // Send all data: fromAddress, toAddress, parcel details
                            context.push('/shippo_rates', extra: {
                              'fromAddress': widget.fromAddress,
                              'toAddress': widget.toAddress,
                              'parcel': {
                                'length': lengthController.text,
                                'width': widthController.text,
                                'height': heightController.text,
                                'distance_unit': 'in',
                                'weight': weightController.text,
                                'mass_unit': 'lb',
                              },
                              'quantity': qtyController.text,
                            });
                          },
                          text: 'Check Shipping Rates',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddressCard({
    required String title,
    required Map<String, dynamic> address,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            address['name'],
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            address['street1'],
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey[700],
            ),
          ),
          Text(
            '${address['city']}, ${address['state']} ${address['zip']}',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey[700],
            ),
          ),
          Text(
            address['country'],
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}