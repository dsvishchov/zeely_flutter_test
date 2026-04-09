import 'package:get/get.dart';

import '/core/data/avatars/avatars_repository.dart';

import '/features/avatars/select/select_avatar_page.dart';
import '/features/avatars/select/select_avatar_page_controller.dart';

final avatarsPages = [
  GetPage(
    name: '/',
    page: () => SelectAvatarPage(),
    binding: BindingsBuilder(() {
      Get.lazyPut(() => AvatarsRepository());
      Get.lazyPut(() => SelectAvatarPageController());
    }),
  ),
];