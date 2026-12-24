// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_policy_alert_strategy_notification_channel_strategy.dart';
import 'alert_policy_alert_strategy_notification_rate_limit.dart';

class const AlertPolicyAlertStrategy({
  /// If an alert policy that was active has no data for this long, any open incidents will close.
  final pulumi.Input<String?>? autoClose,

  /// Control over how the notification channels in `notificationChannels`
  /// are notified when this alert fires, on a per-channel basis.
  /// Structure is documented below.
  final pulumi.Input<
    List<AlertPolicyAlertStrategyNotificationChannelStrategy>?
  >?
  notificationChannelStrategies,

  /// Control when notifications will be sent out.
  /// Each value may be one of: `NOTIFICATION_PROMPT_UNSPECIFIED`, `OPENED`, `CLOSED`.
  final pulumi.Input<List<String>?>? notificationPrompts,

  /// Required for alert policies with a LogMatch condition.
  /// This limit is not implemented for alert policies that are not log-based.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyAlertStrategyNotificationRateLimit?>?
  notificationRateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoClose': ?autoClose,
      'notificationChannelStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertPolicyAlertStrategyNotificationChannelStrategy>,
            List<Map<String, dynamic>>
          >(
            notificationChannelStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  AlertPolicyAlertStrategyNotificationChannelStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationPrompts': ?notificationPrompts,
      'notificationRateLimit':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyAlertStrategyNotificationRateLimit,
            Map<String, dynamic>
          >(notificationRateLimit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoClose: pulumi.decodeOptionalInput(
        map['autoClose'],
        pulumi.decodeString,
      ),
      notificationChannelStrategies: pulumi.decodeOptionalInput(
        map['notificationChannelStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertPolicyAlertStrategyNotificationChannelStrategy.fromMap,
        ),
      ),
      notificationPrompts: pulumi.decodeOptionalInput(
        map['notificationPrompts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationRateLimit: pulumi.decodeOptionalObjectInput(
        map['notificationRateLimit'],
        AlertPolicyAlertStrategyNotificationRateLimit.fromMap,
      ),
    );
  }
}
