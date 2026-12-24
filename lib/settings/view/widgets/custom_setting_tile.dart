import 'package:flutter/material.dart';

class CustomSettingTile extends StatefulWidget {
  const CustomSettingTile({
    super.key,
    required this.icon,
    required this.title,
    required this.trealing,
    required this.isDivder,
  });

  final IconData icon;
  final bool isDivder;
  final String title;
  final Widget trealing;

  @override
  State<CustomSettingTile> createState() => _CustomSettingTileState();
}

class _CustomSettingTileState extends State<CustomSettingTile> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          horizontalTitleGap: 10,
          leading: Icon(widget.icon),
          title: Text(widget.title),
          trailing: widget.trealing,
        ),
        widget.isDivder ? Divider(height: 2) : SizedBox.shrink(),
      ],
    );
  }
}
