// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_user.dart';

/// Settings for a personal compute instance.
class const PersonalComputeInstanceSettings({
  /// A user explicitly assigned to a personal compute instance.
  final pulumi.Input<AssignedUser?>? assignedUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedUser':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedUser,
            Map<String, dynamic>
          >(assignedUser, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedUser: pulumi.decodeOptionalObjectInput(
        map['assignedUser'],
        AssignedUser.fromMap,
      ),
    );
  }
}
