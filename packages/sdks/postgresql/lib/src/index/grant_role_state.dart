// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GrantRole resources.
class const GrantRoleState({
  /// The name of the role that is added to `role`.
  final pulumi.Input<String?>? grantRole,

  /// The name of the role that is granted a new membership.
  final pulumi.Input<String?>? role,

  /// Giving ability to grant membership to others or not for `role`. (Default: false)
  final pulumi.Input<bool?>? withAdminOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantRole': ?grantRole,
      'role': ?role,
      'withAdminOption': ?withAdminOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantRole: pulumi.decodeOptionalInput(
        map['grantRole'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      withAdminOption: pulumi.decodeOptionalInput(
        map['withAdminOption'],
        pulumi.decodeBool,
      ),
    );
  }
}
