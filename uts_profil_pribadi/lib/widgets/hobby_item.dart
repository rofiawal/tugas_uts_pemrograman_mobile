import 'package:flutter/material.dart';
import '../models/profile.dart';

class HobbyItem extends StatelessWidget {
  final Hobby hobby;
  final VoidCallback? onTap;

  const HobbyItem({Key? key, required this.hobby, this.onTap})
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
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: ListTile(
          onTap: onTap,
          leading: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            child: Icon(
              hobby.icon,
              size: 24,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),

          title: Text(
            hobby.nama,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          subtitle: Text(
            hobby.deskripsi,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
        ),
      ),
    );
  }
}
