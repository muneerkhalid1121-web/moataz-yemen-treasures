import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data_service.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Landmark> _allLandmarks = [];
  List<Landmark> _filteredLandmarks = [];
  String _activeFilter = 'الكل';
  Set<String> _favorites = {};

  @override
  void initState() {
    super.initState();
    _loadDataAndFavorites();
  }

  Future<void> _loadDataAndFavorites() async {
    final landmarks = await loadLandmarks();
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _allLandmarks = landmarks;
      _filteredLandmarks = landmarks;
      _favorites = (prefs.getStringList('favorites') ?? []).toSet();
    });
  }

  Future<void> _toggleFavorite(String landmarkName) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favorites.contains(landmarkName)) {
        _favorites.remove(landmarkName);
      } else {
        _favorites.add(landmarkName);
      }
      prefs.setStringList('favorites', _favorites.toList());
      // Re-apply filter if user is in "Favorites" view
      if (_activeFilter == 'المفضلة') {
        _filterLandmarks('المفضلة');
      }
    });
  }

  void _filterLandmarks(String filter) {
    setState(() {
      _activeFilter = filter;
      if (filter == 'الكل') {
        _filteredLandmarks = _allLandmarks;
      } else if (filter == 'المفضلة') {
        _filteredLandmarks = _allLandmarks.where((l) => _favorites.contains(l.name)).toList();
      } else {
        _filteredLandmarks = _allLandmarks.where((l) => l.type == filter).toList();
      }
    });
  }

  Widget _buildFilterChip(String label) {
    bool isActive = _activeFilter == label;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: FilterChip(
        label: Text(label),
        selected: isActive,
        onSelected: (bool selected) {
          if (selected) _filterLandmarks(label);
        },
        backgroundColor: isActive ? Color(0xFF8B4513).withOpacity(0.3) : Colors.grey[200],
        selectedColor: Color(0xFF8B4513).withOpacity(0.8),
        labelStyle: TextStyle(color: isActive ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("دليل معتز لكنوز اليمن", style: TextStyle(fontSize: 24, color: Colors.white)),
        backgroundColor: Color(0xFF8B4513),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(width: 8),
                  _buildFilterChip('الكل'),
                  _buildFilterChip('المفضلة'),
                  _buildFilterChip('قلعة'),
                  _buildFilterChip('مسجد'),
                  _buildFilterChip('قصر'),
                  _buildFilterChip('مدينة'),
                  _buildFilterChip('معبد'),
                  SizedBox(width: 8),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredLandmarks.length,
              itemBuilder: (context, index) {
                final landmark = _filteredLandmarks[index];
                final isFavorite = _favorites.contains(landmark.name);
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 15.0, vertical: 6.0),
                  elevation: 5.0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
                  child: ListTile(
                    leading: CircleAvatar(backgroundImage: AssetImage(landmark.imagePath), radius: 30),
                    title: Text(landmark.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    subtitle: Text(landmark.governorate, style: TextStyle(fontSize: 16, color: Colors.black54)),
                    trailing: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.grey,
                      ),
                      onPressed: () => _toggleFavorite(landmark.name),
                    ),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(landmark: landmark)));
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}