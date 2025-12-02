import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  const InfoCard({Key? key, required this.icon, required this.text, this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.0),
          child: ListTile(
            leading: Icon(
              icon,
              size: 24,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(text, style: TextStyle(fontSize: 16)),
            trailing: onTap != null
                ? Icon(Icons.chevron_right, color: Colors.grey[400])
                : null,
          ),
        ),
      ),
    );
  }
}
