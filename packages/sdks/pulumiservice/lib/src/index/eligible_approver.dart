// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rbac_permission.dart';

class const EligibleApprover({
  /// RBAC permission that gives right to approve.
  final pulumi.Input<RbacPermission?>? rbacPermission,

  /// Name of the team that can approve.
  final pulumi.Input<String?>? teamName,

  /// Login of the user that can approve.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rbacPermission':
          ?pulumi.Input.mapOptionalInputValue<RbacPermission, String>(
            rbacPermission,
            (value) => value.wireValue,
          ),
      'teamName': ?teamName,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rbacPermission: pulumi.decodeEnumOptionalInput(
        map['rbacPermission'],
        RbacPermission.fromValue,
      ),
      teamName: pulumi.decodeOptionalInput(
        map['teamName'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
