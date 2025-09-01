import 'package:flutter/material.dart';
import 'package:profile_module/src/providers/profile_provider.dart';
import 'package:provider/provider.dart';

class ProfileBaseScreen extends StatelessWidget {
  const ProfileBaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, child) {
        if (profileProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (profileProvider.profileModel.toJson().toString() == 'null') {
          return const Center(child: Text('No Data'));
        } else {
          return Text(profileProvider.profileModel.name);
        }
      },
    );
  }
}
