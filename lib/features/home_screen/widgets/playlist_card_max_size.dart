import 'package:flutter/material.dart';

import '../../core/app_texts.dart';

class PlaylistCardMaxSize extends StatefulWidget {

  final List<String> dummyImages;
  final bool? showPlayListTitle;

  const PlaylistCardMaxSize({super.key, required this.dummyImages, this.showPlayListTitle});

  @override
  State<PlaylistCardMaxSize> createState() => _PlaylistCardMaxSizeState();
}

class _PlaylistCardMaxSizeState extends State<PlaylistCardMaxSize> {

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.dummyImages.length, (index) {

            final String asset = widget.dummyImages[index];

            final bool isLastAsset = index == 4;

            return Container(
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
                    color: Color(0xEE262E32).withValues(alpha: .45),
                    offset: Offset(-7, -7),
                    blurRadius: 8.0
                  ),

                  BoxShadow(
                    color: Color(0xEE101012).withValues(alpha: .45),
                    offset: Offset(7, 7),
                    blurRadius: 8.0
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
                    height: 120,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(asset),
                        fit: BoxFit.cover
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24.0),
                        topRight: Radius.circular(24.0)
                      )
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.showPlayListTitle != null)...[
                          if (widget.showPlayListTitle!) ...[
                            AppTexts.medium(
                              text: "Daily mix 1", ///Todo: Replace with playlist name
                              color: Color(0xEEE06D94)
                            ),
                          ]
                        ],
                        AppTexts.medium(
                          text: "six60, mitch james, tiki taane and more", ///Todo: Replace with playlist name
                          color: Color(0xEE989CA0)
                        ),
                      ],
                    )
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
