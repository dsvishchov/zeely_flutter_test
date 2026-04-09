import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '/core/ui/common/common.dart';

class Option<T> {
  Option({
    required this.title,
    this.description,
    required this.selected,
    required this.data,
  });

  final String title;
  final String? description;
  bool selected;
  final T data;
}

class OptionsSelector {
  static Future<List<T>?> show<T>({
    required String title,
    required List<Option<T>> options,
  }) async {
    options = options.obs;

    return await Get.bottomSheet<List<T>>(
      Obx(() => Container(
        margin: const .symmetric(
          horizontal: 16.0,
          vertical: 34.0,
        ),
        padding: const .only(
          left: 20.0,
          right: 8.0,
          top: 24.0,
          bottom: 32.0,
        ),
        decoration: BoxDecoration(
          color: colors.neutral100,
          borderRadius: .all(metrics.borderRadius.large),
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          mainAxisSize: .min,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  title,
                  style: textStyles.headlineLarge,
                ),
                IconButton(
                  icon: SvgAsset(
                    'icon_close_thin',
                    color: colors.primary,
                    width: 14.0,
                  ),
                  padding: .zero,
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const SizedBox(height: 10.0),
            for (final option in options) ...[
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: .start,
                    mainAxisSize: .min,
                    spacing: 10.0,
                    children: [
                      Text(
                        option.title,
                        style: textStyles.labelLarge.demibold,
                      ),
                      if (option.description != null) ...[
                        Text(
                          option.description!,
                          style: textStyles.labelLarge,
                        ),
                      ],
                    ],
                  ),
                  CheckboxButton(
                    value: option.selected,
                    onChanged: (value) {
                      option.selected = value;
                      (options as RxList).refresh();
                    },
                  ),
                ],
              ),
              if (option.description != null) ...[
                const SizedBox(height: 22.0),
              ],
            ],
            const SizedBox(height: 20.0),
            Padding(
              padding: const .only(right: 12.0),
              child: FilledButton(
                onPressed: () {
                  final selectedItems = options
                    .where((option) => option.selected)
                    .map((option) => option.data)
                    .toList();

                  Get.back(result: selectedItems);
                },
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      )),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      enableDrag: false,
    );
  }
}
