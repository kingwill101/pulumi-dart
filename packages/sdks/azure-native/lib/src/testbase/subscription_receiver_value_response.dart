// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The subscription role receiver value.
class const SubscriptionReceiverValueResponse({
  /// The role of the notification receiver.
  final pulumi.Input<String?>? role,

  /// The subscription id of the notification receiver.
  final pulumi.Input<String?>? subscriptionId,

  /// The subscription name of the notification receiver.
  final pulumi.Input<String?>? subscriptionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'role': ?role,
      'subscriptionId': ?subscriptionId,
      'subscriptionName': ?subscriptionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      subscriptionName: pulumi.decodeOptionalInput(
        map['subscriptionName'],
        pulumi.decodeString,
      ),
    );
  }
}
