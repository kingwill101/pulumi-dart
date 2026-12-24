// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kafka Shared Subscription properties
class const KafkaSharedSubscriptionPropertiesResponse({
  /// The minimum number to use in a group for subscription.
  required final pulumi.Input<int> groupMinimumShareNumber,

  /// The name of the shared subscription.
  required final pulumi.Input<String> groupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupMinimumShareNumber': groupMinimumShareNumber,
      'groupName': groupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupMinimumShareNumber: pulumi.decodeInput(
        map['groupMinimumShareNumber'],
        pulumi.decodeInt,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
    );
  }
}
