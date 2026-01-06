import 'package:flutter/material.dart';
import '../models/anime.dart';
import '../widgets/anime_card.dart';

class AnimeSection extends StatelessWidget {
  final String title;
  final List<Anime> animeList;
  final bool showSeeAll;

  const AnimeSection({
    super.key,
    required this.title,
    required this.animeList,
    this.showSeeAll = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (showSeeAll)
                  GestureDetector(
                    onTap: () {
                      // Handle see all tap
                    },
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 16),
              scrollDirection: Axis.horizontal,
              itemCount: animeList.length,
              itemBuilder: (context, index) {
                return AnimeCard(
                  anime: animeList[index],
                  onTap: () {
                    // Handle anime tap
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}