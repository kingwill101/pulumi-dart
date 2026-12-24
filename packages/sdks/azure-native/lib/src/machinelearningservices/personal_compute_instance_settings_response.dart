// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_user_response.dart';

/// Settings for a personal compute instance.
class const PersonalComputeInstanceSettingsResponse({
  /// A user explicitly assigned to a personal compute instance.
  final pulumi.Input<AssignedUserResponse?>? assignedUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedUser':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedUserResponse,
            Map<String, dynamic>
          >(assignedUser, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedUser: pulumi.decodeOptionalObjectInput(
        map['assignedUser'],
        AssignedUserResponse.fromMap,
      ),
    );
  }
}
