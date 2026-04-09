import 'package:equatable/equatable.dart';

// NOTES:
// - freezed should be used here, but to avoid additional dependencies
//   and code generation, let's use equatable and manual fromJson for now.
// - localization and gender/pose/age group names should be handled outside
//   this layer, but for now we'll keep it simple.
class Avatar extends Equatable {
  const Avatar({
    required this.name,
    required this.age,
    required this.gender,
    required this.pose,
    required this.fileName,
  });

  final String name;
  final int age;
  final AvatarGender gender;
  final AvatarPose pose;
  final String fileName;

  factory Avatar.fromJson(Map<String, dynamic> json) {
    return Avatar(
      name: json['name'] as String,
      age: json['age'] as int,
      gender: AvatarGender.values.byName(json['gender'] as String),
      pose: AvatarPose.values.byName(json['pose'] as String),
      fileName: json['fileName'] as String,
    );
  }

  @override
  List<Object?> get props => [
    name,
    age,
    gender,
    pose,
    fileName,
  ];
}

enum AvatarGender {
  male('Male'),
  female('Female');

  final String title;

  const AvatarGender(this.title);
}

enum AvatarPose {
  standing('Standing'),
  sitting('Sitting'),
  selfie('Selfie'),
  carSelfie('Car selfie'),
  walking('Walking');

  final String title;

  const AvatarPose(this.title);
}

enum AvatarAgeGroup {
  youngAdults('Young adults', 18, 24),
  adults('Adults', 25, 39),
  middleAgedAdults('Middle-aged adults', 40, 64),
  olderAdults('Older adults', 65);

  final String title;
  final int minAge;
  final int? maxAge;

  const AvatarAgeGroup(this.title, this.minAge, [this.maxAge]);

  bool matches(int age) {
    return age >= minAge && (maxAge == null || age <= maxAge!);
  }

  String get description => '${minAge}${maxAge != null ? '-${maxAge}' : '+'}';
}