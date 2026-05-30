import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const UltraModernCountryApp());
}

class UltraModernCountryApp extends StatelessWidget {
  const UltraModernCountryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Scout',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.cyan,
        fontFamily: 'Roboto',
      ),
      home: const MainExplorationScreen(),
    );
  }
}

class MainExplorationScreen extends StatefulWidget {
  const MainExplorationScreen({super.key});

  @override
  State<MainExplorationScreen> createState() => _MainExplorationScreenState();
}

class _MainExplorationScreenState extends State<MainExplorationScreen> {
  final TextEditingController _searchController = TextEditingController();
  Map<String, dynamic>? _countryData;
  bool _isLoading = false;
  String _errorMessage = '';

  Future<void> fetchCountryData(String countryName) async {
    if (countryName.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _countryData = null;
    });

    final url =
        Uri.parse('https://restcountries.com/v3.1/name/${countryName.trim()}');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          setState(() {
            _countryData = data[0];
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage =
              'Country not found. Try searching for example: Japan, Italy or Israel.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage =
            'Connection lost. Please check your internet connection.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Futuristic Ambient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF09111E),
                  Color(0xFF0F1A2C),
                  Color(0xFF16263D),
                ],
              ),
            ),
          ),

          // Glowing Background Orb
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyan.withOpacity(0.18),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),

          // 2. Main Content Layer
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 15),

                  // Premium Handsome Logo & Branding
                  _buildPremiumLogo(),

                  const SizedBox(height: 25),

                  // Glassmorphic Search Bar
                  _buildGlassWidget(
                    borderRadius: BorderRadius.circular(50),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 2),
                      child: TextField(
                        controller: _searchController,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: 'Enter country name (e.g., Canada)...',
                          hintStyle: const TextStyle(color: Colors.white38),
                          border: InputBorder.none,
                          icon: const Icon(Icons.search_rounded,
                              color: Colors.cyanAccent),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.arrow_forward_ios_rounded,
                                color: Colors.white60, size: 18),
                            onPressed: () =>
                                fetchCountryData(_searchController.text),
                          ),
                        ),
                        onSubmitted: (value) => fetchCountryData(value),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Content States
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: _isLoading
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.only(top: 80),
                                child: CircularProgressIndicator(
                                    color: Colors.cyanAccent),
                              ),
                            )
                          : _errorMessage.isNotEmpty
                              ? _buildGlassError(_errorMessage)
                              : _countryData != null
                                  ? _buildAdvancedCountryCard()
                                  : _buildModernEmptyState(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ווידג'ט הלוגו החתיך החדש!
  Widget _buildPremiumLogo() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Outer glowing ring
            Container(
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Colors.cyanAccent, Colors.blueAccent],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyanAccent.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
            // Inner glass core
            Container(
              width: 67,
              height: 67,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF09111E),
              ),
              child: const Icon(
                Icons.blur_circular_rounded,
                size: 40,
                color: Colors.cyanAccent,
              ),
            ),
            // Floating mini-orbit planet icon
            const Positioned(
              right: 4,
              top: 4,
              child: Icon(Icons.public_rounded, size: 22, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'GLOBAL SCOUT',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: 3.5,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 50,
          height: 3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              colors: [Colors.cyanAccent, Colors.blueAccent],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Real-time intelligence on world nations',
          style: TextStyle(
              color: Colors.white38, fontSize: 13, letterSpacing: 0.5),
        ),
      ],
    );
  }

  Widget _buildGlassWidget(
      {required Widget child, required BorderRadius borderRadius}) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: borderRadius,
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildModernEmptyState() {
    return Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        children: [
          Icon(Icons.explore_outlined,
              size: 70, color: Colors.cyanAccent.withOpacity(0.3)),
          const SizedBox(height: 16),
          const Text(
            'The World Awaits',
            style: TextStyle(
                color: Colors.white70,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5),
          ),
          const SizedBox(height: 6),
          const Text(
            'Search a country to unlock its official metrics and insights.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white38, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassError(String message) {
    return _buildGlassWidget(
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const Icon(Icons.info_outline_rounded,
                color: Colors.amberAccent, size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedCountryCard() {
    final commonName = _countryData!['name']['common'] ?? 'Unknown';
    final officialName = _countryData!['name']['official'] ?? '';
    final capital = (_countryData!['capital'] as List?)?.first ?? 'N/A';
    final region = _countryData!['region'] ?? 'Unknown';
    final subregion = _countryData!['subregion'] ?? 'Unknown';
    final population = _countryData!['population'] ?? 0;
    final flagUrl = _countryData!['flags']['png'] ?? '';

    return _buildGlassWidget(
      borderRadius: BorderRadius.circular(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                children: [
                  Image.network(
                    flagUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 24, right: 24, bottom: 28, top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  commonName,
                  style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 0.5),
                ),
                const SizedBox(height: 2),
                Text(
                  officialName,
                  style: TextStyle(
                      fontSize: 13,
                      color: Colors.cyanAccent.withOpacity(0.8),
                      fontWeight: FontWeight.w400),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(color: Colors.white10, thickness: 1),
                ),
                _buildModernInfoRow(Icons.location_city_rounded, 'Capital City',
                    capital, Colors.orangeAccent),
                _buildModernInfoRow(Icons.public_rounded, 'Geographical Region',
                    '$region ($subregion)', Colors.lightBlueAccent),
                _buildModernInfoRow(
                    Icons.people_alt_rounded,
                    'Total Population',
                    population.toString().replaceAllMapped(
                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                        (Match m) => '${m[1]},'),
                    Colors.greenAccent),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernInfoRow(
      IconData icon, String title, String value, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 12,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
