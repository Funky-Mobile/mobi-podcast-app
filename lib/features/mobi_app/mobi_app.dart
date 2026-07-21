import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mobi_podcast/features/active_playing_media_screen/active_playing_media_screen.dart';
import 'package:mobi_podcast/features/core/app_assets.dart';
import 'package:mobi_podcast/features/core/app_texts.dart';
import 'package:mobi_podcast/features/home_screen/home_screen.dart';
import 'package:mobi_podcast/shared/mobi_background.dart';
import 'package:mobi_podcast/shared/mobi_buttons.dart';

import '../../shared/mobi_app_bar.dart';

class MobiApp extends StatefulWidget {
  const MobiApp({super.key});

  @override
  State<MobiApp> createState() => _MobiAppState();
}

class _MobiAppState extends State<MobiApp> {

  final scaffoldState = GlobalKey<ScaffoldState>();

  final PageController _pageController = PageController();

  int _selectedIndex = 0;

  double _sliderValue = 0.0;

  final List<Widget> _navScreens = [
    HomeScreen(),
    Center(child: AppTexts.semibold(text: "Search Screen")),
    Center(child: AppTexts.semibold(text: "Library Screen")),
    Center(child: AppTexts.semibold(text: "Premium Screen")),
  ];

  @override
  Widget build(BuildContext context) {
    return MobiBackground(
      key: scaffoldState,
      appbar:  MobiAppBar.defaultAppBar(
        leading: AppTexts.semibold(text: "Good afternoon"),
        actions: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              MobiButtons.iconButton(
                  onPressed: () {
                    ///Todo: Perform an action
                  },
                  icon: ImageIcon(
                    AssetImage(AppAssets.flashIcon),
                    color: Colors.white,
                  )
              ),

              const SizedBox(width: 32.0),
              MobiButtons.iconButton(
                  onPressed: () {
                    ///Todo: Perform an action
                    if (scaffoldState.currentState!.hasDrawer) {
                      if (scaffoldState.currentState!.isDrawerOpen) {
                        scaffoldState.currentState!.closeDrawer();
                      } else {
                        scaffoldState.currentState!.openDrawer();
                      }
                    }
                  },
                  icon: ImageIcon(
                    AssetImage(AppAssets.categoryIcon),
                    color: Colors.white,
                  )
              ),
            ],
          )
        ]
      ),
      drawer: Drawer(
        elevation: 24,
        width: MediaQuery.of(context).size.width * .8,
        shadowColor: Color(0xEE262E32),
        backgroundColor: Color(0xEE282C30),
        child: SafeArea(
          child: Container(
            color: Color(0xEE282C30),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .15),
                      borderRadius: BorderRadius.circular(24.0)
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 52.0,
                          width: 52.0,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xEE058DD9)
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xEE005EA3),
                                Color(0xEE11A8FD)
                              ],
                            ),
                            shape: BoxShape.circle
                          ),
                          child: Center(
                            child: AppTexts.semibold(text: "CODE WITH SETSO".substring(0, 1)),
                          ),
                        ),

                        const SizedBox(width: 16.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppTexts.semibold(
                              text: "Code With Setso"
                            ),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AppTexts.semibold(
                                  text: "123",
                                  fontSize: 14.0
                                ),

                                const SizedBox(width: 4),
                                AppTexts.medium(
                                  text: "Followers",
                                  fontSize: 12.0,
                                  color: Color(0xEE7F8489)
                                ),

                                // Vertical divider
                                Container(
                                  height: 16,
                                  width: 1,
                                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                                  color: Color(0xEE7F8489)
                                ),


                                AppTexts.semibold(
                                  text: "12",
                                  fontSize: 14.0
                                ),

                                const SizedBox(width: 4),
                                AppTexts.medium(
                                    text: "Following",
                                    fontSize: 12.0,
                                    color: Color(0xEE7F8489)
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40.0),
                  Column(
                    children: [
                      _buildDrawerListTile(
                        label: "Profile",
                        icon: CupertinoIcons.heart
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: _buildDrawerListTile(
                          label: "Recently played",
                          icon: CupertinoIcons.stopwatch
                        ),
                      ),
                      _buildDrawerListTile(
                        label: "Settings and Privacy",
                        icon: Icons.settings
                      )
                    ],
                  ),

                  const SizedBox(height: 40.0),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .15),
                      borderRadius: BorderRadius.circular(26.0)
                    ),
                    child: Column(
                      children: [
                        AppTexts.semibold(
                          text: "Notifications"
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AppTexts.medium(
                                text: "You don’t have any updates, yet...",
                                fontSize: 12.0
                              ),

                              const SizedBox(height: 8.0),
                              AppTexts.medium(
                                text: "When you get playlist likes, followers, and more, you’ll get a notification here.",
                                fontSize: 12.0,
                                color: Color(0xEE7F8489),
                                align: TextAlign.center
                              ),
                            ],
                          ),
                        ),

                        MobiButtons.iconButtonColored(
                          onPressed: () => {
                            ///Todo: Create a blend
                          },
                          icon: AppTexts.semibold(
                            text: "Create a blend",
                            fontSize: 14.0
                          ),
                          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 24.0)
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        )
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (val) {
                setState(() {
                  _selectedIndex = val;
                });
              },
              children: _navScreens,
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              constraints: BoxConstraints(
                minWidth: double.infinity,
                maxHeight: 260.0,
              ),
              decoration: BoxDecoration(
                color: Color(0xEE282C30),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xEE41464F),
                    Color(0xEE2F3338),
                    Color(0xEE2F3338),
                  ]
                ),
                border: Border.all(
                  color: Color(0xEE41464F),
                  width: 1
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32.0),
                  topRight: Radius.circular(32.0),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xEE101012),
                    blurRadius: 30
                  )
                ]
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Column(
                  children: [
                    ListTile(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (route) => ActivePlayingMediaScreen())),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(AppAssets.dummyImage1)
                      ),
                      title: AppTexts.semibold(
                        text: "Don't Do Drugs",
                        fontSize: 14.0
                      ),
                      subtitle: AppTexts.semibold(
                        text: "Medikal BYK",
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
                                AssetImage(AppAssets.pauseIcon),
                                color: Color(0xEE7F8489),
                              )
                            ),

                            MobiButtons.flatIconButton(
                              onPressed: () => {
                                ///Todo: Pause playing media
                              },
                              icon: ImageIcon(
                                AssetImage(AppAssets.heartIcon),
                                color: Color(0xEE7F8489),
                              )
                            ),

                            MobiButtons.flatIconButton(
                              onPressed: () => {
                                ///Todo: Pause playing media
                              },
                              icon: ImageIcon(
                                AssetImage(AppAssets.volumeIcon),
                                color: Color(0xEE7F8489),
                              )
                            ),
                          ],
                        ),
                      ),
                    ),

                    Slider(
                      value: _sliderValue,
                      onChanged: (value) {
                        ///Todo: Change
                        setState(() {
                          _sliderValue = value;
                        });
                      },
                      activeColor: Color(0xEE058DD9),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 40),
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              width: double.infinity,
              height: 80.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xEE2F353A),
                    Color(0xEE1C1F22)
                  ]
                ),
                border: Border.all(
                  color: Color(0xEE2C3036),
                  width: 4.0
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xEE485057),
                    blurRadius: 22.0,
                    offset: Offset(-5, -5)
                  ),
                  BoxShadow(
                    color: Color(0xEE1F2427),
                    blurRadius: 22.0,
                    offset: Offset(5, 5)
                  ),
                ]
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildBottomNavItem(iconReference: AppAssets.homeIcon, label: "Home", index: 0),
                  _buildBottomNavItem(iconReference: AppAssets.searchIcon, label: "Search", index: 1),
                  _buildBottomNavItem(iconReference: AppAssets.libraryIcon, label: "Library", index: 2),
                  _buildBottomNavItem(iconReference: AppAssets.premiumIcon, label: "Premium", index: 3),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDrawerListTile({required String label, required IconData icon}) {
    return                       InkWell(
      onTap: () => {
        ///Todo: Navigate to the corresponding screen
      },
      borderRadius: BorderRadius.circular(26.0),
      child: Row(
        children: [
          MobiButtons.iconButton(
              onPressed: () => {},
              icon: Icon(
                icon,
                color: Colors.white,
              )
          ),

          const SizedBox(width: 16.0),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(26.0)
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: AppTexts.semibold(
                    text: label
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBottomNavItem({required String iconReference, required String label, required int index}) {

    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        _pageController.jumpToPage(index);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageIcon(
            AssetImage(iconReference),
            color: isSelected ? Colors.white : Color(0xEE7F8489),
          ),

          const SizedBox(height: 4.0),
          AppTexts.medium(
            text: label,
            fontSize: 14.0,
            color: isSelected ? Colors.white : Color(0xEE7F8489)
          )
        ],
      ),
    );
  }
}
