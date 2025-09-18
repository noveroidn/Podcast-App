import 'package:flutter/material.dart';
import 'package:podcast/data/data_list_podcast.dart';
import 'package:podcast/widget/card_podcast.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Trending Podcasts", style: TextStyle(
          color: Colors.white,
          fontFamily: "SFProDisplay"
        ),
        ),
        backgroundColor: Color(0xFF1E1E1E),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          children: getListPodcast.map((item) {
            return CardPodcast(
              image: item["image"] ?? "",
              title: item["title"] ?? "",
              duration: item["duration"] ?? "",
              published_at: item["published_at"] ?? "",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(
                      image: item["image"] ?? "",
                      title: item["title"] ?? "",
                      duration: item["duration"] ?? "",
                      dateAt: item["date_at"] ?? "",
                      publishedAt: item["published_at"] ?? "",
                      postContent: item["post_content"] ?? "",
                      devdetail: item["devdetail"] ?? "",
                    ),
                  ),
                );
              },
            );
          }).toList(),
        )
      ),
    );
  }
}
