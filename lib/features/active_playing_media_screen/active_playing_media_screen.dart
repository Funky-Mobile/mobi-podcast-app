import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mobi_podcast/features/active_playing_media_screen/widgets/media_controls_widget.dart';
import 'package:mobi_podcast/features/artist_bio_screen/artist_bio_screen.dart';
import 'package:mobi_podcast/features/core/app_assets.dart';
import 'package:mobi_podcast/features/core/app_texts.dart';
import 'package:mobi_podcast/features/events_screen/event_booking_screen.dart';
import 'package:mobi_podcast/shared/mobi_app_bar.dart';
import 'package:mobi_podcast/shared/mobi_background.dart';
import 'package:mobi_podcast/shared/mobi_buttons.dart';

class ActivePlayingMediaScreen extends StatefulWidget {
  const ActivePlayingMediaScreen({super.key});

  @override
  State<ActivePlayingMediaScreen> createState() => _ActivePlayingMediaScreenState();
}

class _ActivePlayingMediaScreenState extends State<ActivePlayingMediaScreen> {

  @override
  Widget build(BuildContext context) {
    return MobiBackground(
      appbar: MobiAppBar.defaultAppBar(
        leading: MobiButtons.iconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.keyboard_backspace_outlined,
            color: Colors.white
          )
        ),
        title: Column(
          children: [
            AppTexts.medium(
              text: "Playing from playlist",
              color: Color(0xEE989CA0),
              fontSize: 12.0
            ),
            AppTexts.medium(
              text: "mega hit mix",
              fontSize: 12.0
            )
          ],
        ),
        actions: [
          MobiButtons.iconButton(
            onPressed: () => {
              ///Todo: Open drawer/menu
            },
            icon: Icon(
              CupertinoIcons.ellipsis_vertical,
              color: Colors.white
            )
          ),
        ]
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [

              Center(
                child: Container(
                  height: 180,
                  width: 180,
                  margin: const EdgeInsets.symmetric(vertical: 80.0),
                  decoration: BoxDecoration(
                    color: Color(0xEE282C30),
                    borderRadius: BorderRadius.circular(24.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xEE262E32),
                        offset: Offset(-3, -3),
                        blurRadius: 16.0
                      ),
                      BoxShadow(
                        color: Color(0xEE101012).withValues(alpha: .75),
                        offset: Offset(3, 3),
                        blurRadius: 16.0
                      )
                    ],
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(32.0),
                        child: Image.asset(AppAssets.dummyImage1)
                      ),

                      Center(
                        child: Container(
                          height: 180,
                          width: 180,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: .2),
                            borderRadius: BorderRadius.circular(32.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              MediaControlsWidget(),

              ListTile(
                leading: ImageIcon(
                  AssetImage(AppAssets.mobileMediaIcon),
                  color: Colors.white,
                  size: 28.0,
                ),
                title: AppTexts.semibold(
                  text: "Current device",
                  fontSize: 14.0
                ),
                subtitle: AppTexts.semibold(
                  text: "This phone",
                  fontSize: 12.0,
                  color: Color(0xEE7F8489)
                ),
                trailing: IntrinsicWidth(
                  child: Row(
                    children: [
                      MobiButtons.flatIconButton(
                        onPressed: () => {
                          ///Todo: Pause playing media
                        },
                        icon: ImageIcon(
                          AssetImage(AppAssets.shareMediaIcon),
                          color: Colors.white
                        )
                      ),

                      MobiButtons.flatIconButton(
                        onPressed: () => {
                          ///Todo: Pause playing media
                        },
                        icon: ImageIcon(
                          AssetImage(AppAssets.sortMediaIcon),
                          color: Colors.white
                        )
                      )
                    ],
                  ),
                ),
                contentPadding: EdgeInsets.zero,
              ),

              Container(
                margin: const EdgeInsets.symmetric(vertical: 40),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xEE282C30),
                  borderRadius: BorderRadius.circular(26.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xEE262E32),
                      offset: Offset(-7, -7),
                      blurRadius: 20.0
                    ),

                    BoxShadow(
                      color: Color(0xEE101012).withValues(alpha: .75),
                      offset: Offset(7, 7),
                      blurRadius: 20.0
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          MobiButtons.iconButton(
                            onPressed: () => {},
                            icon: ImageIcon(
                              AssetImage(AppAssets.shareMediaIcon),
                              color: Colors.white,
                            ),
                          ),

                          AppTexts.semibold(
                            text: "Lyrics"
                          ),

                          MobiButtons.iconButton(
                            onPressed: () => {},
                            icon: ImageIcon(
                              AssetImage(AppAssets.maximizeIcon),
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      height: 208.0,
                      padding: const EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: .15),
                        borderRadius: BorderRadius.circular(26.0),
                      ),
                      child: Text.rich(
                        TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                              text: "Don’t remind me i’m minding my own damn business don’t try to find me ",
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.w600,
                                color: Colors.white
                              )
                            ),

                            TextSpan(
                              text: "I’m better left alone than in this it doesn’t surprise me do you really think that i could care",
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.w600,
                                color: Color(0xEE7F8489)
                              )
                            )
                          ]
                        )
                      ),
                    )
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.all(24.0),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xEE282C30),
                  borderRadius: BorderRadius.circular(26.0),
                  boxShadow: [
                    BoxShadow(
                        color: Color(0xEE262E32),
                        offset: Offset(-7, -7),
                        blurRadius: 20.0
                    ),

                    BoxShadow(
                        color: Color(0xEE101012).withValues(alpha: .75),
                        offset: Offset(7, 7),
                        blurRadius: 20.0
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTexts.semibold(
                      text: "About the artist",
                      color: Colors.white
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(26.0),
                        child: SizedBox(
                          height: 240.0,
                          width: double.infinity,
                          child: Stack(
                            children: [
                              Image.asset(
                                AppAssets.dummyImage4,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),

                              Container(
                                width: double.infinity,
                                height: double.infinity,
                                color: Colors.black.withValues(alpha: .2),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),

                    ListTile(
                      title: AppTexts.semibold(
                        text: "Oliver Mountain",
                        fontSize: 14.0
                      ),
                      subtitle: AppTexts.semibold(
                        text: "24,419,528 monthly listeners",
                        fontSize: 12.0,
                        color: Color(0xEE7F8489)
                      ),
                      trailing: MobiButtons.iconButton(
                        onPressed: () => {
                          ///Todo: Pause playing media
                        },
                        icon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: AppTexts.semibold(
                            text: "Follow",
                            color: Colors.white
                          ),
                        )
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),

                    const SizedBox(height: 8.0),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 12.0,
                          color: Color(0xEE7F8489)
                        ),
                          children: <TextSpan>[
                            TextSpan(
                              text: "An internet based vocalist, producer, writer, director and performance artist, Oliver Tree...",
                            ),

                            TextSpan(
                              text: "See more",
                              recognizer: TapGestureRecognizer()..onTap = () {
                                Navigator.of(context).push(MaterialPageRoute(builder: (route) => ArtistBioScreen()));
                              },
                              style: TextStyle(
                                color: Colors.white
                              )
                            )
                          ]
                      )
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40.0),
              Container(
                padding: const EdgeInsets.all(24.0),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xEE282C30),
                  borderRadius: BorderRadius.circular(26.0),
                  boxShadow: [
                    BoxShadow(
                        color: Color(0xEE262E32),
                        offset: Offset(-7, -7),
                        blurRadius: 20.0
                    ),

                    BoxShadow(
                        color: Color(0xEE101012).withValues(alpha: .75),
                        offset: Offset(7, 7),
                        blurRadius: 20.0
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTexts.semibold(
                      text: "Live events",
                      color: Colors.white
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(26.0),
                        child: SizedBox(
                          height: 240.0,
                          width: double.infinity,
                          child: Stack(
                            children: [
                              Image.asset(
                                AppAssets.dummyImage5,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),

                              Container(
                                width: double.infinity,
                                height: double.infinity,
                                color: Colors.black.withValues(alpha: .2),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),

                    ListTile(
                      title: AppTexts.semibold(
                        text: "Jun 9 - July 19",
                        fontSize: 14.0
                      ),
                      subtitle: AppTexts.semibold(
                          text: "4 events on tour",
                          fontSize: 12.0,
                          color: Color(0xEE7F8489)
                      ),
                      trailing: MobiButtons.iconButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (route) => EventBookingScreen())),
                          icon: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: AppTexts.semibold(
                                text: "Find tickets",
                                color: Colors.white
                            ),
                          )
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),

              ///Leave a padding at the bottom to space the items above the bottom container
              const SizedBox(height: 80.0)
            ],
          ),
        ),
      )
    );
  }
}
