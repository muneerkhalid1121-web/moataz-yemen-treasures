import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'data_service.dart';

class DetailsScreen extends StatelessWidget {
  final Landmark landmark;
  const DetailsScreen({Key? key, required this.landmark}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(landmark.name, style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF8B4513),
        actions: [
          IconButton(
            icon: Icon(Icons.share, color: Colors.white),
            onPressed: () {
              final String textToShare = 
                'اكتشف كنزاً من كنوز اليمن:\n'
                '${landmark.name} في محافظة ${landmark.governorate}.\n\n'
                '${landmark.story}';
              Share.share(textToShare);
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(landmark.imagePath, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(landmark.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26)),
                  SizedBox(height: 8),
                  Text(landmark.governorate, style: TextStyle(fontSize: 18, color: Colors.grey[700])),
                ],
              ),
            ),
            Divider(thickness: 1, indent: 16, endIndent: 16),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                landmark.story,
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 18, height: 1.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}