import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '/core/data/avatars/avatar.dart';
import '/core/ui/avatars/widgets/avatar_thumbnail.dart';
import '/core/ui/common/common.dart';

import '/features/avatars/select/select_avatar_page_controller.dart';

class SelectAvatarPage extends StatelessWidget {
  SelectAvatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: GetBuilder<SelectAvatarPageController>(
        builder: _page,
      ),
    );
  }

  Widget _page(SelectAvatarPageController controller) {
    return Padding(
      padding: metrics.padding.page,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          _header(),
          const SizedBox(height: 14.0),
          _filters(controller),
          const SizedBox(height: 20.0),
          Expanded(
            child: controller.avatars.isEmpty
              ? _noResults(controller)
              : _avatars(controller),
          ),
        ],
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      leading: IconButton(
        padding: const .only(right: 2.0),
        icon: SvgAsset(
          'icon_chevron_left',
          color: colors.primary,
          width: 9.0,
        ),
        onPressed: () {
          // TODO: should go back to the previous screen
        },
      ),
    );
  }

  Widget _header() {
    return Text(
      'All avatars',
      style: textStyles.headlineLarge,
    );
  }

  Widget _filters(
    SelectAvatarPageController controller,
  ) {
    return Row(
      spacing: 8.0,
      children: [
        if (controller.hasFilters)
          FilterResetButton(
            onTap: () => controller.resetFilters(),
          ),
        FilterDropdownButton(
          title: 'Gender',
          count: controller.genders.length,
          onTap: () => selectGenders(controller),
        ),
        FilterDropdownButton(
          title: 'Age',
          count: controller.ageGroups.length,
          onTap: () => selectAgeGroups(controller),
        ),
        FilterDropdownButton(
          title: 'Pose',
          count: controller.poses.length,
          onTap: () => selectPoses(controller),
        ),
      ],
    );
  }

  Widget _avatars(
    SelectAvatarPageController controller,
  ) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.736,
        mainAxisSpacing: 8.0,
        crossAxisSpacing: 8.0,
      ),
      padding: const.only(top: 4.0),
      itemCount: controller.avatars.length,
      itemBuilder: (_, index) =>
        AvatarThumbnail(avatar: controller.avatars[index]),
    );
  }

  Widget _noResults(
    SelectAvatarPageController controller,
  ) {
    return Padding(
      padding: const .only(bottom: 64.0),
      child: Center(
        child: FractionallySizedBox(
          widthFactor: 0.75,
          child: Column(
            mainAxisAlignment: .center,
            children: [
              const PngAsset(
                'illustration_no_results',
                width: 165.0,
              ),
              Text(
                'Nothing was found using these filters',
                style: textStyles.headlineMedium.bold.copyWith(
                  height: 1.15,
                ),
                textAlign: .center,
                softWrap: true,
              ),
              const SizedBox(height: 24.0),
              OutlinedButton(
                onPressed: () => controller.resetFilters(),
                child: const Text('Clear filters'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> selectGenders(
    SelectAvatarPageController controller,
  ) async {
    controller.applyFilters(
      genders: await OptionsSelector.show(
        title: 'Gender',
        options: AvatarGender.values.map((gender) =>
          Option(
            title: switch (gender) {
              .male => 'Men',
              .female => 'Women',
            },
            selected: controller.genders.contains(gender),
            data: gender,
          ),
        ).toList(),
      ),
    );
  }

  Future<void> selectAgeGroups(
    SelectAvatarPageController controller,
  ) async {
    controller.applyFilters(
      ageGroups: await OptionsSelector.show(
        title: 'Age',
        options: AvatarAgeGroup.values.map((ageGroup) =>
          Option(
            title: ageGroup.title,
            description: ageGroup.description,
            selected: controller.ageGroups.contains(ageGroup),
            data: ageGroup,
          ),
        ).toList(),
      ),
    );
  }

  Future<void> selectPoses(
    SelectAvatarPageController controller,
  ) async {
    controller.applyFilters(
      poses: await OptionsSelector.show(
        title: 'Pose',
        options: AvatarPose.values.map((pose) =>
          Option(
            title: pose.title,
            selected: controller.poses.contains(pose),
            data: pose,
          ),
        ).toList(),
      ),
    );
  }
}
