import 'package:flutter/material.dart';

class MobiAppBar {
  static PreferredSize defaultAppBar({
    Widget? leading,
    Widget? title,
    List<Widget>? actions
  }) {
    return PreferredSize(
      preferredSize: Size(double.infinity, 0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (leading != null)...[
              leading
            ],

            if (title != null)...[
              title,

              if (actions == null)...[
                IconButton(
                  onPressed: null,
                  icon: SizedBox.shrink()
                )
              ]
            ],

            if (actions != null && actions.isNotEmpty)...[
              ...actions
            ]
          ],
        ),
      ),
    );
  }
}
