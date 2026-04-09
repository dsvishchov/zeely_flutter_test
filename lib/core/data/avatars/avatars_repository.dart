import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'avatar.dart';

class AvatarsRepository {
  Future<List<Avatar>> getAvatars({
    List<AvatarGender>? genders,
    List<AvatarAgeGroup>? ageGroups,
    List<AvatarPose>? poses,
  }) async {
    // NOTE: Obviously this should be replaced with a real implementation.
    final data = await rootBundle.loadString(
      'assets/data/avatars/avatars.json',
    );
    final json = jsonDecode(data) as List<dynamic>;
    // ------------------------------------------------------------------

    var avatars = json.map((item) =>
      Avatar.fromJson(item as Map<String, dynamic>));

    if (genders != null && genders.isNotEmpty) {
      avatars = avatars.where(
        (avatar) => genders.contains(avatar.gender),
      );
    }

    if (poses != null && poses.isNotEmpty) {
      avatars = avatars.where(
        (avatar) => poses.contains(avatar.pose)
      );
    }

    if (ageGroups != null && ageGroups.isNotEmpty) {
      avatars = avatars.where(
        (avatar) => ageGroups.any(
          (group) => group.matches(avatar.age),
        ),
      );
    }

    return avatars.toList();
  }
}
