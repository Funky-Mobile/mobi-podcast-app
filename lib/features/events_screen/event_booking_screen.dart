  import 'package:flutter/material.dart';
import 'package:mobi_podcast/shared/mobi_background.dart';

import '../../shared/mobi_app_bar.dart';
import '../../shared/mobi_buttons.dart';
import '../core/app_texts.dart';

class EventBookingScreen extends StatefulWidget {
    const EventBookingScreen({super.key});

    @override
    State<EventBookingScreen> createState() => _EventBookingScreenState();
  }

  class _EventBookingScreenState extends State<EventBookingScreen> {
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
                text: "Oliver Tree", ///Todo: Replace name with selected artist name
                fontSize: 16.0
              ),
            ],
          )
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: AppTexts.semibold(
                    text: "Near ${"Accra Central"}",
                    fontSize: 14.0
                  ),
                  subtitle: AppTexts.semibold(
                    text: "this artist has no upcoming concerts near chennai",
                    fontSize: 12.0,
                    color: Color(0xEE7F8489)
                  ),
                  trailing: MobiButtons.iconButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (route) => EventBookingScreen())),
                    icon: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: AppTexts.semibold(
                        text: "Change location",
                        color: Colors.white,
                        fontSize: 12.0
                      ),
                    )
                  ),
                  contentPadding: EdgeInsets.zero,
                ),

                const SizedBox(height: 20.0),
                AppTexts.semibold(
                  text: "Other locations",
                  fontSize: 16.0
                ),

                const SizedBox(height: 8.0),
                Column(
                  children: List.generate(6, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: ListTile(
                        leading: Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                              gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xEE2F353A),
                                    Color(0xEE1C1F22)
                                  ]
                              ),
                              boxShadow: [
                                BoxShadow(
                                    color: Color(0xEE1F2427),
                                    offset: Offset(5, 5),
                                    blurRadius: 16.0
                                ),
                                BoxShadow(
                                    color: Color(0xEE485057),
                                    offset: Offset(-5, -5),
                                    blurRadius: 16.0
                                )
                              ],
                              border: Border.all(
                                  color: Color(0xEE2C3036),
                                  width: 2.0
                              )
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppTexts.medium(
                                text: "Jul", ///Todo: Replace with actual date
                                fontSize: 12.0
                              ),
                              AppTexts.semibold(
                                text: "19", ///Todo: Replace with actual date
                                fontSize: 16.0
                              ),
                            ],
                          ),
                        ),
                        title: AppTexts.semibold(
                          text: "Governors ball music festival",
                          fontSize: 14.0
                        ),
                        subtitle: AppTexts.semibold(
                          text: "Fri, 8 pm | flushing meadows park, queens",
                          fontSize: 12.0,
                          color: Color(0xEE7F8489)
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                    );
                  }),
                )
              ],
            ),
          ),
        )
      );
    }
  }
