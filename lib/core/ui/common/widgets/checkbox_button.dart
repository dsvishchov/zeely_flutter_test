import 'package:flutter/material.dart';

import '/core/ui/common/common.dart';

class CheckboxButton extends StatelessWidget {
  const CheckboxButton({
    super.key,
    required this.value,
    this.onChanged,
  });

  final bool value;
  final Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged?.call(!value),
      child: Container(
        width: metrics.checkboxSize,
        height: metrics.checkboxSize,
        margin: const .all(12.0),
        decoration: BoxDecoration(
          borderRadius: .all(metrics.borderRadius.extraSmall),
          border: value
            ? null
            : .all(color: colors.neutral300),
          color: value
            ? colors.primary
            : Colors.transparent,
        ),
        child: value
          ? SvgAsset(
              'icon_checkmark',
              color: colors.secondary,
              boxWidth: 10.0,
            )
          : null,
      ),
    );
  }
}
