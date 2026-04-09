import 'package:flutter/material.dart';

import '/core/data/avatars/avatar.dart';
import '/core/ui/common/common.dart';

class AvatarThumbnail extends StatelessWidget {
  const AvatarThumbnail({
    super.key,
    required this.avatar,
  });

  final Avatar avatar;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: .all(metrics.borderRadius.medium),
      child: Container(
        constraints: const BoxConstraints.expand(),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/data/avatars/thumbnails/${avatar.fileName}'),
            fit: .cover,
            alignment: .topLeft,
          ),
        ),
        child: Stack(
          alignment: .bottomLeft,
          clipBehavior: .antiAlias,
          children: [
            Positioned.fill(
              child: _gradientOverlay(),
            ),
            Positioned(
              child: Padding(
                padding: const .only(left: 8.0, bottom: 8.0),
                child: _info(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column _info() {
    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: .min,
      spacing: 3.0,
      children: [
        Text(
          avatar.name,
          style: textStyles.headlineSmall.secondary,
        ),
        Opacity(
          opacity: 0.8,
          child: Row(
            children: [
              Text(
                avatar.gender.title,
                style: textStyles.labelSmall.secondary,
              ),
              Container(
                width: 1.0,
                height: 1.0,
                margin: const .symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  color: colors.secondary
                ),
              ),
              Text(
                '${avatar.age}',
                style: textStyles.labelSmall.secondary,
              ),
            ],
          ),
        )],
    );
  }

  Widget _gradientOverlay() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: .topCenter,
          end: .bottomCenter,
          colors: [
            Color(0x00000000),
            Color(0x00000000),
            Color(0xCC000000),
          ],
        ),
      ),
    );
  }
}