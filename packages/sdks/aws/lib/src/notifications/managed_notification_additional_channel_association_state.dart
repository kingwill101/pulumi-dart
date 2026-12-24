// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagedNotificationAdditionalChannelAssociation resources.
class const ManagedNotificationAdditionalChannelAssociationState({
  /// ARN of the channel to associate with the managed notification.
  final pulumi.Input<String?>? channelArn,

  /// ARN of the managed notification to associate the channel with.
  final pulumi.Input<String?>? managedNotificationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelArn': ?channelArn,
      'managedNotificationArn': ?managedNotificationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelArn: pulumi.decodeOptionalInput(
        map['channelArn'],
        pulumi.decodeString,
      ),
      managedNotificationArn: pulumi.decodeOptionalInput(
        map['managedNotificationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
