import 'package:get/get.dart';

import '/core/data/avatars/avatar.dart';
import '/core/data/avatars/avatars_repository.dart';

class SelectAvatarPageController extends GetxController {
  List<Avatar> avatars = [];

  List<AvatarGender> genders = [];
  List<AvatarAgeGroup> ageGroups = [];
  List<AvatarPose> poses = [];

  @override
  void onInit() {
    super.onInit();
    getAvatars();
  }

  Future<void> getAvatars() async {
    final source = Get.find<AvatarsRepository>();

    avatars = await source.getAvatars(
      genders: genders,
      ageGroups: ageGroups,
      poses: poses,
    );
    update();
  }

  Future<void> applyFilters({
    List<AvatarGender>? genders,
    List<AvatarAgeGroup>? ageGroups,
    List<AvatarPose>? poses,
  }) async {
    this.genders = genders ?? this.genders;
    this.ageGroups = ageGroups ?? this.ageGroups;
    this.poses = poses ?? this.poses;

    await getAvatars();
  }

  Future<void> resetFilters() async {
    genders = [];
    ageGroups = [];
    poses = [];

    await getAvatars();
  }

  bool get hasFilters =>
    genders.isNotEmpty || ageGroups.isNotEmpty || poses.isNotEmpty;
}