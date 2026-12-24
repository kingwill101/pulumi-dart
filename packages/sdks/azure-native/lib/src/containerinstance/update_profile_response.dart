// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_profile_rolling_update_profile_response.dart';

/// Used by the customer to specify the way to update the Container Groups in NGroup.
class const UpdateProfileResponse({
  /// This profile allows the customers to customize the rolling update.
  final pulumi.Input<UpdateProfileRollingUpdateProfileResponse?>?
  rollingUpdateProfile,
  final pulumi.Input<String?>? updateMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rollingUpdateProfile':
          ?pulumi.Input.mapOptionalInputValue<
            UpdateProfileRollingUpdateProfileResponse,
            Map<String, dynamic>
          >(rollingUpdateProfile, (value) => value.toMap()),
      'updateMode': ?updateMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rollingUpdateProfile: pulumi.decodeOptionalObjectInput(
        map['rollingUpdateProfile'],
        UpdateProfileRollingUpdateProfileResponse.fromMap,
      ),
      updateMode: pulumi.decodeOptionalInput(
        map['updateMode'],
        pulumi.decodeString,
      ),
    );
  }
}
