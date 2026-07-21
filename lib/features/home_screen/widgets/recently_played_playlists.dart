import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_texts.dart';

class RecentlyPlayedPlaylists extends StatefulWidget {
  const RecentlyPlayedPlaylists({super.key});

  @override
  State<RecentlyPlayedPlaylists> createState() => _RecentlyPlayedPlaylistsState();
}

class _RecentlyPlayedPlaylistsState extends State<RecentlyPlayedPlaylists> {

  final List<String> _dummyImages = [
    AppAssets.dummyImage1,
    AppAssets.dummyImage2,
    AppAssets.dummyImage3,
    AppAssets.dummyImage1,
    AppAssets.dummyImage2
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_dummyImages.length, (index) {

            final String asset = _dummyImages[index];

            final bool isLastAsset = index == 4;

            return Container(
              // height: 170.0,
              width: 140.0,
              margin: EdgeInsets.only(left: 16.0, right: isLastAsset ? 16.0 : 0),
              decoration: BoxDecoration(
                  border: BoxBorder.fromLTRB(
                    top: BorderSide(
                      color: Color(0xEE3B4047),
                      width: 1,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(24.0),
                  boxShadow: [
                    BoxShadow(
                        color: Color(0xEE262E32),
                        offset: Offset(-7, -7),
                        blurRadius: 16.0
                    ),

                    BoxShadow(
                        color: Color(0xEE101012).withValues(alpha: .75),
                        offset: Offset(7, 7),
                        blurRadius: 16.0
                    )
                  ],
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xEE353A40),
                        Color(0xEE16171B),
                      ]
                  )
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 90,
                    // width: 80,
                    margin: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(asset),
                            fit: BoxFit.cover
                        ),
                        borderRadius: BorderRadius.circular(24.0)
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: AppTexts.medium(
                        text: "Mega Hit Mix", ///Todo: Replace with playlist name
                        color: Color(0xEE989CA0)
                    ),
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
