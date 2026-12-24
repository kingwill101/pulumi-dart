// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_account_permission_group_get_account_permission_group_args_doc}
/// Arguments for getAccountPermissionGroup.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_permission_group_get_account_permission_group_args_doc}
class const GetAccountPermissionGroupArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Permission Group identifier tag.
  required final pulumi.Input<String> permissionGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'permissionGroupId': permissionGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      permissionGroupId: pulumi.decodeInput(
        map['permissionGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
