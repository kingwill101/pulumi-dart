// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MqttBridgeRoute Shared subscription properties
class const MqttBridgeRouteSharedSubscriptionResponse({
  /// The group shared subscription minimum share number.
  required final pulumi.Input<int> groupMinimumShareNumber,

  /// The group name for Shared subscription.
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
