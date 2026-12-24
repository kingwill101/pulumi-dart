// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role.dart';

/// Describes the compute profile.
class const ComputeProfile({
  /// The list of roles in the cluster.
  final pulumi.Input<List<Role>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<Role>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) => pulumi.Input.encodeList<Role, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, Role.fromMap),
      ),
    );
  }
}
