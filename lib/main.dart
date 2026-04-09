import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '/core/ui/common/common.dart';
import '/features/avatars/pages.dart';

void main() {
  runApp(const ZeelyApp());
}

class ZeelyApp extends StatelessWidget {
  const ZeelyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Zeely',
      initialRoute: '/',
      getPages: [
        ...avatarsPages,
      ],
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      enableLog: false,
    );
  }
}
