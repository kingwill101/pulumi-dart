// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_response.dart';

/// Describes the compute profile.
class const ComputeProfileResponse({
  /// The list of roles in the cluster.
  final pulumi.Input<List<RoleResponse>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoleResponse>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<RoleResponse, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, RoleResponse.fromMap),
      ),
    );
  }
}
