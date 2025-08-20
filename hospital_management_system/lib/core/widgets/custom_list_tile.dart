import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final VoidCallback? onTap;
  final Color? textColor;
  final Color? subtitleColor;
  final EdgeInsets? contentPadding;
  final double? horizontalTitleGap;
  final Widget? trailing;

  const CustomListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingIcon,
    this.trailingIcon,
    this.onTap,
    this.textColor,
    this.subtitleColor,
    this.contentPadding,
    this.horizontalTitleGap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          color: textColor ?? Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(
                color: subtitleColor ?? Colors.grey,
              ),
            )
          : null,
      leading: leadingIcon != null
          ? Icon(
              leadingIcon,
              color: Colors.grey.shade700,
            )
          : null,
      trailing: trailing ?? (trailingIcon != null
          ? Icon(
              trailingIcon,
              color: Colors.grey.shade700,
            )
          : null),
      onTap: onTap,
      contentPadding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      horizontalTitleGap: horizontalTitleGap ?? 16,
    );
  }
}
