// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTriggerEventSubscriptionStatus.
class const GetTriggerEventSubscriptionStatusResult({
  /// Event Subscription Status.
  final String? status,

  /// Trigger name.
  final String? triggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status, 'triggerName': ?triggerName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      triggerName: pulumi.decodeOptional(
        map['triggerName'],
        pulumi.decodeString,
      ),
    );
  }
}
