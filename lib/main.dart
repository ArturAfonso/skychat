import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skychat/app/data/services/settings_storage_service.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o SharedPreferences uma única vez antes do app subir
  await SettingsStorageService.instance.init();

  runApp(
    GetMaterialApp(
      title: "Skychat",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
