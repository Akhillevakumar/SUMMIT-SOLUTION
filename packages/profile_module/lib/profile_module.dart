library profile_module;

import 'package:flutter/src/widgets/framework.dart';
import 'package:get_it/get_it.dart';
import 'package:module_manager/module_manager.dart';
import 'package:profile_module/src/providers/profile_provider.dart';
import 'package:profile_module/src/view/profile_base_screen.dart';
import 'package:provider/provider.dart';

class ProfileModule implements Module {
  @override
  void registerDependencies(GetIt locator) {
    locator.registerLazySingleton(() => ProfileProvider());
  }

  @override
  Map<String, WidgetBuilder> getRoutes() {
    return {
      '/profile': (context) => MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) {
                ProfileProvider();
              }),
            ],
            child: ProfileBaseScreen(),
          ),
    };
  }
}
