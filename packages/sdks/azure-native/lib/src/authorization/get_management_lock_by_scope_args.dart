// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_management_lock_by_scope_args_doc}
/// Arguments for getManagementLockByScope.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_management_lock_by_scope_args_doc}
class const GetManagementLockByScopeArgs({
  /// The name of lock.
  required final pulumi.Input<String> lockName,

  /// The scope for the lock.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lockName': lockName, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lockName: pulumi.decodeInput(map['lockName'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
