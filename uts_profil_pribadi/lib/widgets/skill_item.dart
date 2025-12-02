import 'package:flutter/material.dart';
import '../models/profile.dart';

class SkillItem extends StatelessWidget {
  final Skill skill;
  final VoidCallback? onTap;
  const SkillItem({Key? key, required this.skill, this.onTap})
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
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        // 3. Bungkus konten Card dengan InkWell
        child: InkWell(
          onTap: onTap, // Panggil fungsi onTap saat diklik
          borderRadius: BorderRadius.circular(
            12,
          ), // Agar efek klik mengikuti bentuk card
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Icon(skill.icon, size: 24, color: skill.color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        skill.nama,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: skill.level),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOutCubic,
                  builder: (context, animatedValue, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: animatedValue,
                            minHeight: 6,
                            backgroundColor: skill.color.withOpacity(0.2),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              skill.color,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "${(animatedValue * 100).toInt()}% Mastery",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey[600]),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
