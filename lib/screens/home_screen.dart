import 'package:flutter/material.dart';
import '../data/anime_data.dart';
import '../widgets/featured_carousel.dart';
import '../widgets/anime_section.dart';
import '../widgets/continue_watching_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 120), // Space for continue watching
            child: Column(
              children: [
                // Featured Carousel
                FeaturedCarousel(animeList: AnimeData.featuredAnime),
                
                const SizedBox(height: 20),
                
                // Top Airing Section
                AnimeSection(
                  title: 'Top Airing',
                  animeList: AnimeData.topAiring,
                ),
                
                const SizedBox(height: 10),
                
                // New Episode Releases Section
                AnimeSection(
                  title: 'New Episode Releases',
                  animeList: AnimeData.newEpisodes,
                ),
                
                const SizedBox(height: 20),
              ],
            ),
          ),
          // Continue Watching positioned just above bottom nav
          if (AnimeData.continueWatching.isNotEmpty)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.black.withValues(alpha: 0.9),
                child: ContinueWatchingSection(animeList: AnimeData.continueWatching),
              ),
            ),
        ],
      ),
    );
  }
}