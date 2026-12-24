// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_profile_rolling_update_profile.dart';

/// Used by the customer to specify the way to update the Container Groups in NGroup.
class const UpdateProfile({
  /// This profile allows the customers to customize the rolling update.
  final pulumi.Input<UpdateProfileRollingUpdateProfile?>? rollingUpdateProfile,
  final pulumi.Input<dynamic>? updateMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rollingUpdateProfile':
          ?pulumi.Input.mapOptionalInputValue<
            UpdateProfileRollingUpdateProfile,
            Map<String, dynamic>
          >(rollingUpdateProfile, (value) => value.toMap()),
      'updateMode': ?updateMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rollingUpdateProfile: pulumi.decodeOptionalObjectInput(
        map['rollingUpdateProfile'],
        UpdateProfileRollingUpdateProfile.fromMap,
      ),
      updateMode: pulumi.decodeOptionalInput(
        map['updateMode'],
        (value) => value,
      ),
    );
  }
}
