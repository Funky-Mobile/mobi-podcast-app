import 'package:flutter/material.dart';

class MobiBackground extends StatefulWidget {

  final Widget body;
  final Widget? drawer;
  final PreferredSize? appbar;
  final Widget? bottomNavBar;

  const MobiBackground({super.key, this.appbar, this.drawer, this.bottomNavBar, required this.body});

  @override
  State<MobiBackground> createState() => _MobiBackgroundState();
}

class _MobiBackgroundState extends State<MobiBackground> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: widget.key,
      drawer: widget.drawer,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xEE353A40),
              Color(0xEE353A40),
              Color(0xEE16171B).withValues(alpha: .6),
              Color(0xEE16171B).withValues(alpha: .6),
              Color(0xEE16171B).withValues(alpha: .6),
            ]
          )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Custom AppBar
            if (widget.appbar != null)...[
              SafeArea(child: widget.appbar!)
            ],

            Expanded(child: widget.body)
          ],
        )
      ),
      bottomNavigationBar: widget.bottomNavBar,
    );
  }
}
