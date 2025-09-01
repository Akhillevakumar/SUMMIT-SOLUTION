import 'package:flutter/cupertino.dart';
import 'package:profile_module/src/model/profile_model.dart';
import 'package:profile_module/src/network/profile_service.dart';
import 'package:provider/provider.dart';

class ProfileProvider extends ChangeNotifier {
  bool isLoading = false;
  late ProfileModel profileModel;

  getProfile() async {
    isLoading = true;
    try {
      profileModel = await ProfileService().fetchProfiles();
    } catch (e) {
      isLoading = false;
    }
    isLoading = false;

    notifyListeners();
  }
}
