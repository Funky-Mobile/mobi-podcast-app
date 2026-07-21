import 'package:flutter/material.dart';
import 'package:mobi_podcast/shared/mobi_background.dart';

import '../../shared/mobi_app_bar.dart';
import '../../shared/mobi_buttons.dart';
import '../core/app_assets.dart';
import '../core/app_texts.dart';

class ArtistBioScreen extends StatefulWidget {
  const ArtistBioScreen({super.key});

  @override
  State<ArtistBioScreen> createState() => _ArtistBioScreenState();
}

class _ArtistBioScreenState extends State<ArtistBioScreen> {

  final String artistBio = "An internet based vocalist, producer, writer, director and performance artist, Oliver Tree explores the intersection where pop and alternative meet sonically and has arrived where art and entertainment collide visually. From comedy to action sports, mock reality TV drama to WWF wrestling in his live shows, the world of Oliver Tree is unlike any artist who has come before him. A Santa Cruz, California native, Tree has emerged as a polymath from many different projects and iterations over the last 10 years. As unpredictable as one artist can be, no one can seem to put their finger on what Oliver Tree will do next. Unafraid to make you laugh, cry, think profoundly or feel completely uncomfortable for the length of a 4 minute music video, he is on the road to developing his own blueprint for packaging and marketing pop culture in the internet era. Versatile in every sense of the word, Tree not only explores every type of entertainment but also every type of genre in his music alike. The box he puts himself in is limitless. It has no boundaries. Oliver Tree has built a multimedia project designed to challenge people's perspective of what art is, and he's not the slightest bit concerned what anyone has to say about it!";

  final List<String> _socialIcons = [
    AppAssets.instagram,
    AppAssets.twitter,
    AppAssets.facebook,
    AppAssets.copyLink
  ];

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
            AppTexts.semibold(
              text: "Oliver Tree",
              fontSize: 16.0
            ),
          ],
        )
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 24.0),
                  decoration: BoxDecoration(
                    color: Color(0xEE282C30),
                    borderRadius: BorderRadius.circular(26.0),
                    border: BoxBorder.all(
                        color: Color(0xEE7F8489).withValues(alpha: .2)
                    ),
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
                  child: Container(
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(AppAssets.artistBioCardBackground),
                            fit: BoxFit.cover
                        )
                    ),
                    width: double.infinity,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 240.0,
                                width: double.infinity,
                                child: Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(26.0),
                                      child: Image.asset(
                                        AppAssets.dummyImage4,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: 260.0,
                                      ),
                                    ),

                                    Container(
                                      width: double.infinity,
                                      height: 260.0,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(alpha: .2),
                                        borderRadius: BorderRadius.circular(26.0),
                                      ),
                                    )
                                  ],
                                ),
                              ),

                              const SizedBox(height: 24.0),
                              Column(
                                children: [
                                  AppTexts.semibold(
                                      text: "${24419528}",
                                      fontSize: 28.0
                                  ),
                                  AppTexts.medium(
                                      text: "Monthly listeners",
                                      color: Color(0xEE7F8489)
                                  ),

                                  const SizedBox(height: 24.0),
                                  MobiButtons.iconButtonColored(
                                      onPressed: () => {
                                        ///Todo: Do nothing
                                      },
                                      icon: AppTexts.medium(
                                          text: "${324}th in the world"
                                      )
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),

                        Container(
                          padding: EdgeInsets.all(24.0),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: .15),
                            borderRadius: BorderRadius.circular(26.0),
                          ),
                          child: AppTexts.medium(
                              text: artistBio,
                              fontSize: 16.0,
                              color: Color(0xEE7F8489)
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(40.0),
                          child: Column(
                            children: [
                              Container(
                                height: 70.0,
                                width: 70.0,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            AppAssets.dummyImage5
                                        ),
                                        fit: BoxFit.cover
                                    ),
                                    shape: BoxShape.circle,
                                    border: BoxBorder.all(
                                        color: Colors.white,
                                        width: 2
                                    )
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 24.0),
                                child: Column(
                                  children: [
                                    AppTexts.medium(
                                        text: "Post by",
                                        color: Color(0xEE7F8489)
                                    ),

                                    AppTexts.medium(
                                        text: "Oliver tree",
                                        color: Colors.white
                                    )
                                  ],
                                ),
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(_socialIcons.length, (index) {
                                  final icon = _socialIcons[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                    child: IconButton(
                                        onPressed: () => {
                                          ///Todo: Go to social profile
                                        },
                                        style: IconButton.styleFrom(
                                            side: BorderSide(
                                                color: Colors.white
                                            )
                                        ),
                                        icon: ImageIcon(
                                          AssetImage(icon),
                                          color: Colors.white,
                                        )
                                    ),
                                  );
                                }),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                ///Leave a padding at the bottom to space the items above the bottom container
                const SizedBox(height: 80.0)
              ],
            ),
          ),
        ],
      )
    );
  }
}
