// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_account_role_get_account_role_args_doc}
/// Arguments for getAccountRole.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_role_get_account_role_args_doc}
class const GetAccountRoleArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Role identifier tag.
  required final pulumi.Input<String> roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'roleId': roleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
    );
  }
}
