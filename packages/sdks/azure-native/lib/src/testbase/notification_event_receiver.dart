// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_receiver_value.dart';

/// A notification event receivers.
class const NotificationEventReceiver({
  /// The type of the notification event receiver.
  final pulumi.Input<String?>? receiverType,

  /// The notification event receiver value.
  final pulumi.Input<NotificationReceiverValue?>? receiverValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'receiverType': ?receiverType,
      'receiverValue':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationReceiverValue,
            Map<String, dynamic>
          >(receiverValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      receiverType: pulumi.decodeOptionalInput(
        map['receiverType'],
        pulumi.decodeString,
      ),
      receiverValue: pulumi.decodeOptionalObjectInput(
        map['receiverValue'],
        NotificationReceiverValue.fromMap,
      ),
    );
  }
}
