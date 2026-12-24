// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The represent of missing permissions
class const PermissionsMissingDryrunPrerequisiteResultResponse({
  /// The permission list
  final pulumi.Input<List<String>?>? permissions,

  /// The recommended role to resolve permissions missing
  final pulumi.Input<String?>? recommendedRole,

  /// The permission scope
  final pulumi.Input<String?>? scope,

  /// The type of dryrun result.
  /// Expected value is 'permissionsMissing'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions': ?permissions,
      'recommendedRole': ?recommendedRole,
      'scope': ?scope,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recommendedRole: pulumi.decodeOptionalInput(
        map['recommendedRole'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
