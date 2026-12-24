// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_notification_policy_get_notification_policy_args_doc}
/// Arguments for getNotificationPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_get_notification_policy_get_notification_policy_args_doc}
class const GetNotificationPolicyArgs({
  /// The account id
  final pulumi.Input<String?>? accountId,

  /// The unique identifier of a notification policy
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'policyId': policyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
