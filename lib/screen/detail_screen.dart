import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String image;
  final String title;
  final String duration;
  final String dateAt;
  final String publishedAt;
  final String postContent;
  final String devdetail;

  const DetailScreen({
    Key? key,
    required this.image,
    required this.title,
    required this.duration,
    required this.dateAt,
    required this.publishedAt,
    required this.postContent,
    required this.devdetail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Podcast Detail'),
        backgroundColor: const Color(0xFF1E1E1E),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(image),
                  fit: BoxFit.cover,
                ),
              ),
              height: 300,
              width: double.infinity,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Duration: $duration",
              style: const TextStyle(color: Colors.white70),
            ),
            Text(
              "Date: $dateAt",
              style: const TextStyle(color: Colors.white70),
            ),
            Text(
              "Published: $publishedAt",
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Text(
              postContent,
              style: const TextStyle(color: Colors.white),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  devdetail,
                  style: const TextStyle(
                    color: Colors.white38,
                    fontFamily: "SFProDisplay",
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
