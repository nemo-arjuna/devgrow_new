import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/material_provider.dart';
import '../models/learning_material.dart';
import '../widgets/category_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'dart';
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);

    // Initialize data setelah frame pertama
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeData();
    });
  }

  void _initializeData() async {
    try {
      await Provider.of<MaterialProvider>(context, listen: false).initialize();
      setState(() {
        _isInitialized = true;
      });
    } catch (error) {
      print('Error initializing data: $error');
      setState(() {
        _isInitialized = true; // Tetap set true meski error
      });
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    Provider.of<MaterialProvider>(
      context,
      listen: false,
    ).searchMaterials(query);
  }

  void _clearSearch() {
    _searchController.clear();
    Provider.of<MaterialProvider>(context, listen: false).searchMaterials('');
  }

  void _onCategorySelected(String categoryId) {
    setState(() {
      _selectedCategory = categoryId;
    });
    Provider.of<MaterialProvider>(
      context,
      listen: false,
    ).filterByCategory(categoryId);
  }

  void _onLectureTap(int index) {
    final material = Provider.of<MaterialProvider>(
      context,
      listen: false,
    ).materials[index];
    print('Selected: ${material.title}');
  }

  void _onMenuPressed() {
    print('Menu button pressed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: _buildAppBarContent(),
      ),
      body: !_isInitialized ? _buildLoadingScreen() : _buildMainContent(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildLoadingScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(Color(0xFF007BFF)),
          ),
          SizedBox(height: 16),
          Text(
            'Loading...',
            style: TextStyle(fontSize: 14, color: Color(0xFF6C757D)),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subtitle "Grow Today!"
            _buildSubtitle(),

            const SizedBox(height: 20), // Reduced from 24

            // Category Horizontal Scroll dengan fixed height
            SizedBox(
              height: 120, // Fixed height untuk kategori
              child: CategorySection(
                selectedCategory: _selectedCategory,
                onCategorySelected: _onCategorySelected,
              ),
            ),

            const SizedBox(height: 20), // Reduced from 24

            // Search Bar
            _buildSearchBar(),

            const SizedBox(height: 20), // Reduced from 24

            // Lectures Header
            _buildLecturesHeader(),

            const SizedBox(height: 12), // Reduced from 16

            // Lectures List - PAKAI EXPANDED
            Expanded(
              child: _buildLecturesListContent(),
            ),
          ],
        ),
      ),
    );
  }

  // Pisahkan content lectures list
  Widget _buildLecturesListContent() {
    return Consumer<MaterialProvider>(
      builder: (context, materialProvider, child) {
        if (materialProvider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(Color(0xFF007BFF)),
            ),
          );
        }

        if (materialProvider.materials.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 48, color: Color(0xFF6C757D)),
                SizedBox(height: 16),
                Text(
                  'No lectures found',
                  style: TextStyle(fontSize: 14, color: Color(0xFF6C757D)),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: materialProvider.materials.length,
          itemBuilder: (context, index) {
            final material = materialProvider.materials[index];
            return _buildLectureCard(material, index);
          },
        );
      },
    );
  }

  // AppBar Content dengan menu dan DevGrow sejajar
  Widget _buildAppBarContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Tombol Menu
        IconButton(
          icon: const Icon(Icons.menu, size: 28, color: Color(0xFF000000)),
          onPressed: _onMenuPressed,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),

        const SizedBox(width: 16),

        // Tulisan DevGrow - sekarang sejajar dengan menu
        const Text(
          'DevGrow',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.black,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }

  // Subtitle "Grow Today!" - dipindah ke bawah AppBar
  Widget _buildSubtitle() {
    return const Padding(
      padding: EdgeInsets.only(left: 16.0), // Diadjust agar sejajar dengan menu
      child: Text(
        'Grow Today!',
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w300,
          color: Color(0xFF6C757D),
          letterSpacing: -0.3,
          fontStyle: FontStyle.normal,
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          const Icon(Icons.search, color: Color(0xFF6C757D), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Color(0xFF6C757D), fontSize: 14),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: const TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, size: 18, color: Color(0xFF6C757D)),
              onPressed: _clearSearch,
            ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildLecturesHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Lectures',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          Text(
            'View All',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF007BFF), // Changed to blue
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLecturesList() {
    return _buildLecturesListContent();
  }

  Widget _buildLectureCard(LearningMaterial material, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onLectureTap(index),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Circle indicator
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9ECEF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Color(0xFF6C757D),
                    size: 20,
                  ),
                ),

                const SizedBox(width: 16),

                // Text content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        material.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Let\'s Start ${material.title} →',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6C757D),
                        ),
                      ),
                    ],
                  ),
                ),

                // Arrow icon
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Color(0xFF6C757D),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: 0,
      backgroundColor: Colors.white,
      selectedItemColor: const Color(0xFF007BFF),
      unselectedItemColor: const Color(0xFF6C757D),
      selectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined, size: 24),
          activeIcon: Icon(Icons.home, size: 24),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark_outlined, size: 24),
          activeIcon: Icon(Icons.bookmark, size: 24),
          label: 'Bookmark',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.leaderboard_outlined, size: 24),
          activeIcon: Icon(Icons.leaderboard, size: 24),
          label: 'Growpoints',
        ),
      ],
      onTap: (index) {
        print('Selected tab: $index');
      },
    );
  }
}