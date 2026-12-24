// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notifications_managed_notification_additional_channel_association_managed_notification_additional_channel_association_args_doc}
/// The set of arguments for ManagedNotificationAdditionalChannelAssociation.
/// {@endtemplate}
/// {@macro pulumi_notifications_managed_notification_additional_channel_association_managed_notification_additional_channel_association_args_doc}
class const ManagedNotificationAdditionalChannelAssociationArgs({
  /// ARN of the channel to associate with the managed notification.
  required final pulumi.Input<String> channelArn,

  /// ARN of the managed notification to associate the channel with.
  required final pulumi.Input<String> managedNotificationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelArn': channelArn,
      'managedNotificationArn': managedNotificationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelArn: pulumi.decodeInput(map['channelArn'], pulumi.decodeString),
      managedNotificationArn: pulumi.decodeInput(
        map['managedNotificationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
