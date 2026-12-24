// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_management_lock_at_subscription_level_args_doc}
/// Arguments for getManagementLockAtSubscriptionLevel.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_management_lock_at_subscription_level_args_doc}
class const GetManagementLockAtSubscriptionLevelArgs({
  /// The name of the lock to get.
  required final pulumi.Input<String> lockName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lockName': lockName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lockName: pulumi.decodeInput(map['lockName'], pulumi.decodeString),
    );
  }
}
