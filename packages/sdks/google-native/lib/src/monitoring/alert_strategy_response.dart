// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_channel_strategy_response.dart';
import 'notification_rate_limit_response.dart';

/// Control over how the notification channels in notification_channels are notified when this alert fires.
class const AlertStrategyResponse({
  /// If an alert policy that was active has no data for this long, any open incidents will close
  required final pulumi.Input<String> autoClose,

  /// Control how notifications will be sent out, on a per-channel basis.
  required final pulumi.Input<List<NotificationChannelStrategyResponse>>
  notificationChannelStrategy,

  /// Required for alert policies with a LogMatch condition.This limit is not implemented for alert policies that are not log-based.
  required final pulumi.Input<NotificationRateLimitResponse>
  notificationRateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoClose': autoClose,
      'notificationChannelStrategy':
          pulumi.Input.mapInputValue<
            List<NotificationChannelStrategyResponse>,
            List<Map<String, dynamic>>
          >(
            notificationChannelStrategy,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationChannelStrategyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationRateLimit':
          pulumi.Input.mapInputValue<
            NotificationRateLimitResponse,
            Map<String, dynamic>
          >(notificationRateLimit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoClose: pulumi.decodeInput(map['autoClose'], pulumi.decodeString),
      notificationChannelStrategy: pulumi.decodeInput(
        map['notificationChannelStrategy'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationChannelStrategyResponse.fromMap,
        ),
      ),
      notificationRateLimit: pulumi.decodeObjectInput(
        map['notificationRateLimit'],
        NotificationRateLimitResponse.fromMap,
      ),
    );
  }
}
