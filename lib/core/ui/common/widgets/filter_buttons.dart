import 'package:flutter/material.dart';

import '/core/ui/common/common.dart';

class FilterButton extends StatelessWidget {
  const FilterButton({
    super.key,
    required this.child,
    this.onTap,
  });

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const .symmetric(horizontal: 12.0),
        height: metrics.buttonHeight.medium,
        decoration: BoxDecoration(
          borderRadius: .all(metrics.borderRadius.small),
          border: .all(color: colors.neutral200),
        ),
        child: child,
      ),
    );
  }
}

class FilterResetButton extends StatelessWidget {
  const FilterResetButton({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return FilterButton(
      onTap: onTap,
      child: SvgAsset(
        'icon_close_thick',
        color: colors.primary,
        boxWidth: 10.0,
      ),
    );
  }
}

class FilterDropdownButton extends StatelessWidget {
  const FilterDropdownButton({
    super.key,
    required this.title,
    this.count,
    this.onTap,
  });

  final String title;
  final int? count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return FilterButton(
      onTap: onTap,
      child: Row(
        mainAxisSize: .min,
        children: [
          Text(
            title,
            style: textStyles.labelMedium.demibold,
          ),
          if (count != null && count! > 0) ...[
            const SizedBox(width: 4.0),
            Badge.count(count: count!),
          ],
          const SizedBox(width: 14.0),
          SvgAsset(
            'icon_chevron_left',
            color: colors.primary,
            width: 6.0,
            rotation: -90.0,
          ),
        ],
      ),
    );
  }
}
