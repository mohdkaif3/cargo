import 'dart:ui';
import 'package:cargo/components/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../components/custom_button.dart';
import '../components/gradient_text.dart';
import '../components/my_textfield.dart';
import '../components/mybottom_navbar.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controllers for editable address fields
  final fromNameCtrl = TextEditingController();
  final fromStreetCtrl = TextEditingController();
  final fromCityCtrl = TextEditingController();
  final fromStateCtrl = TextEditingController();
  final fromZipCtrl = TextEditingController();
  final fromCountryCtrl = TextEditingController();

  final toNameCtrl = TextEditingController();
  final toStreetCtrl = TextEditingController();
  final toCityCtrl = TextEditingController();
  final toStateCtrl = TextEditingController();
  final toZipCtrl = TextEditingController();
  final toCountryCtrl = TextEditingController();

  @override
  void dispose() {
    fromNameCtrl.dispose();
    fromStreetCtrl.dispose();
    fromCityCtrl.dispose();
    fromStateCtrl.dispose();
    fromZipCtrl.dispose();
    fromCountryCtrl.dispose();

    toNameCtrl.dispose();
    toStreetCtrl.dispose();
    toCityCtrl.dispose();
    toStateCtrl.dispose();
    toZipCtrl.dispose();
    toCountryCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: const Color(0xFF2D3754),
    );

    final sectionTitleStyle = GoogleFonts.poppins(
      fontWeight: FontWeight.w700,
      fontSize: 18,
      color: const Color(0xFF2D3754),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFD),
      extendBody: true,
      appBar: const CustomAppBar(title: 'Cargo', showBackButton: false),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    GradientText(
                      "Plan Your Shipment",
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Enter origin and destination addresses",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // From Address Card
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFF8FAFD), Color(0xFFE8F0FE)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFF5C6BC0),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.place,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text("From Address", style: sectionTitleStyle),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildAddressFields(
                        fromNameCtrl,
                        fromStreetCtrl,
                        fromCityCtrl,
                        fromStateCtrl,
                        fromZipCtrl,
                        fromCountryCtrl,
                        labelStyle,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // To Address Card
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFF8FAFD), Color(0xFFFEEDED)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF5350),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text("To Address", style: sectionTitleStyle),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildAddressFields(
                        toNameCtrl,
                        toStreetCtrl,
                        toCityCtrl,
                        toStateCtrl,
                        toZipCtrl,
                        toCountryCtrl,
                        labelStyle,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Next Button
              Center(
                child: SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: "Continue to Package Details",
                    onPressed: () {
                      if ([
                        fromNameCtrl.text,
                        fromStreetCtrl.text,
                        fromCityCtrl.text,
                        fromStateCtrl.text,
                        fromZipCtrl.text,
                        fromCountryCtrl.text,
                        toNameCtrl.text,
                        toStreetCtrl.text,
                        toCityCtrl.text,
                        toStateCtrl.text,
                        toZipCtrl.text,
                        toCountryCtrl.text,
                      ].any((element) => element.trim().isEmpty)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please fill all address fields"),
                            backgroundColor: Color(0xFFEF5350),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                            ),
                          ),
                        );
                        return;
                      }

                      context.push('/describe', extra: {
                        "fromAddress": {
                          "name": fromNameCtrl.text.trim(),
                          "street1": fromStreetCtrl.text.trim(),
                          "city": fromCityCtrl.text.trim(),
                          "state": fromStateCtrl.text.trim(),
                          "zip": fromZipCtrl.text.trim(),
                          "country": fromCountryCtrl.text.trim(),
                        },
                        "toAddress": {
                          "name": toNameCtrl.text.trim(),
                          "street1": toStreetCtrl.text.trim(),
                          "city": toCityCtrl.text.trim(),
                          "state": toStateCtrl.text.trim(),
                          "zip": toZipCtrl.text.trim(),
                          "country": toCountryCtrl.text.trim(),
                        },
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const MyBottomNavbar(),
    );
  }

  Widget _buildAddressFields(
      TextEditingController nameCtrl,
      TextEditingController streetCtrl,
      TextEditingController cityCtrl,
      TextEditingController stateCtrl,
      TextEditingController zipCtrl,
      TextEditingController countryCtrl,
      TextStyle labelStyle,
      ) {
    return Column(
      children: [
        MyTextField(
          hintText: "Name",
          controller: nameCtrl,
          prefixIcon: Icons.person_outline,
        ),
        const SizedBox(height: 12),
        MyTextField(
          hintText: "Street",
          controller: streetCtrl,
          prefixIcon: Icons.home_outlined,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: MyTextField(
                hintText: "City",
                controller: cityCtrl,
                prefixIcon: Icons.location_city_outlined,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: MyTextField(
                hintText: "State",
                controller: stateCtrl,
                prefixIcon: Icons.map_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: MyTextField(
                hintText: "ZIP Code",
                controller: zipCtrl,
                prefixIcon: Icons.markunread_mailbox_outlined,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: MyTextField(
                hintText: "Country",
                controller: countryCtrl,
                prefixIcon: Icons.public_outlined,
              ),
            ),
          ],
        ),
      ],
    );
  }
}