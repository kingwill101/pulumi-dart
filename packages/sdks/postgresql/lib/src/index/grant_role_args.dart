// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_grant_role_grant_role_args_doc}
/// The set of arguments for GrantRole.
/// {@endtemplate}
/// {@macro pulumi_index_grant_role_grant_role_args_doc}
class const GrantRoleArgs({
  /// The name of the role that is added to `role`.
  required final pulumi.Input<String> grantRole,

  /// The name of the role that is granted a new membership.
  required final pulumi.Input<String> role,

  /// Giving ability to grant membership to others or not for `role`. (Default: false)
  final pulumi.Input<bool?>? withAdminOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantRole': grantRole,
      'role': role,
      'withAdminOption': ?withAdminOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantRole: pulumi.decodeInput(map['grantRole'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      withAdminOption: pulumi.decodeOptionalInput(
        map['withAdminOption'],
        pulumi.decodeBool,
      ),
    );
  }
}
