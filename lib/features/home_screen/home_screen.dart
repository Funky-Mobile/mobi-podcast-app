import 'package:flutter/material.dart';
import 'package:mobi_podcast/features/home_screen/widgets/playlist_card_max_size.dart';
import 'package:mobi_podcast/features/home_screen/widgets/recently_played_playlists.dart';
import 'package:mobi_podcast/shared/mobi_background.dart';

import '../../shared/mobi_app_bar.dart';
import '../../shared/mobi_buttons.dart';
import '../core/app_assets.dart';
import '../core/app_texts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final List<String> _dummyImages = [
    AppAssets.dummyImage2,
    AppAssets.dummyImage3,
    AppAssets.dummyImage1,
    AppAssets.dummyImage2,
    AppAssets.dummyImage1
  ];

  @override
  Widget build(BuildContext context) {
    return MobiBackground(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: AppTexts.semibold(text: "Recently played"),
            ),

            RecentlyPlayedPlaylists(),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: AppTexts.semibold(text: "To get you started"),
            ),
            PlaylistCardMaxSize(dummyImages: _dummyImages, showPlayListTitle: true),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: AppTexts.semibold(text: "Try something else"),
            ),
            PlaylistCardMaxSize(dummyImages: _dummyImages),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: AppTexts.semibold(text: "Today’s biggest hits"),
            ),
            PlaylistCardMaxSize(dummyImages: _dummyImages),



            ///Leave a padding at the bottom to space the items above the bottom container
            const SizedBox(height: 280.0)
          ],
        ),
      )
    );
  }
}
