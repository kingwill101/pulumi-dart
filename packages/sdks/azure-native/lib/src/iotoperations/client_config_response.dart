// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_queue_limit_response.dart';

/// The settings of Client Config.
class const ClientConfigResponse({
  /// Upper bound of a client's Keep Alive, in seconds.
  final pulumi.Input<int?>? maxKeepAliveSeconds,

  /// Upper bound of Message Expiry Interval, in seconds.
  final pulumi.Input<int?>? maxMessageExpirySeconds,

  /// Max message size for a packet in Bytes.
  final pulumi.Input<int?>? maxPacketSizeBytes,

  /// Upper bound of Receive Maximum that a client can request in the CONNECT packet.
  final pulumi.Input<int?>? maxReceiveMaximum,

  /// Upper bound of Session Expiry Interval, in seconds.
  final pulumi.Input<int?>? maxSessionExpirySeconds,

  /// The limit on the number of queued messages for a subscriber.
  final pulumi.Input<SubscriberQueueLimitResponse?>? subscriberQueueLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxKeepAliveSeconds': ?maxKeepAliveSeconds,
      'maxMessageExpirySeconds': ?maxMessageExpirySeconds,
      'maxPacketSizeBytes': ?maxPacketSizeBytes,
      'maxReceiveMaximum': ?maxReceiveMaximum,
      'maxSessionExpirySeconds': ?maxSessionExpirySeconds,
      'subscriberQueueLimit':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriberQueueLimitResponse,
            Map<String, dynamic>
          >(subscriberQueueLimit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxKeepAliveSeconds: pulumi.decodeOptionalInput(
        map['maxKeepAliveSeconds'],
        pulumi.decodeInt,
      ),
      maxMessageExpirySeconds: pulumi.decodeOptionalInput(
        map['maxMessageExpirySeconds'],
        pulumi.decodeInt,
      ),
      maxPacketSizeBytes: pulumi.decodeOptionalInput(
        map['maxPacketSizeBytes'],
        pulumi.decodeInt,
      ),
      maxReceiveMaximum: pulumi.decodeOptionalInput(
        map['maxReceiveMaximum'],
        pulumi.decodeInt,
      ),
      maxSessionExpirySeconds: pulumi.decodeOptionalInput(
        map['maxSessionExpirySeconds'],
        pulumi.decodeInt,
      ),
      subscriberQueueLimit: pulumi.decodeOptionalObjectInput(
        map['subscriberQueueLimit'],
        SubscriberQueueLimitResponse.fromMap,
      ),
    );
  }
}
