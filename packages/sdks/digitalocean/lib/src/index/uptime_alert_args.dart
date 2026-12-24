// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uptime_alert_notification.dart';

/// {@template pulumi_index_uptime_alert_uptime_alert_args_doc}
/// The set of arguments for UptimeAlert.
/// {@endtemplate}
/// {@macro pulumi_index_uptime_alert_uptime_alert_args_doc}
class const UptimeAlertArgs({
  /// A unique identifier for a check
  required final pulumi.Input<String> checkId,

  /// The comparison operator used against the alert's threshold. Must be one of `greaterThan` or `lessThan`.
  final pulumi.Input<String?>? comparison,

  /// A human-friendly display name.
  final pulumi.Input<String?>? name,

  /// The notification settings for a trigger alert.
  required final pulumi.Input<List<UptimeAlertNotification>> notifications,

  /// Period of time the threshold must be exceeded to trigger the alert. Must be one of `2m`, `3m`, `5m`, `10m`, `15m`, `30m` or `1h`.
  final pulumi.Input<String?>? period,

  /// The threshold at which the alert will enter a trigger state. The specific threshold is dependent on the alert type.
  final pulumi.Input<int?>? threshold,

  /// The type of health check to perform. Must be one of `latency`, `down`, `downGlobal` or `sslExpiry`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkId': checkId,
      'comparison': ?comparison,
      'name': ?name,
      'notifications':
          pulumi.Input.mapInputValue<
            List<UptimeAlertNotification>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<
                  UptimeAlertNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'period': ?period,
      'threshold': ?threshold,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkId: pulumi.decodeInput(map['checkId'], pulumi.decodeString),
      comparison: pulumi.decodeOptionalInput(
        map['comparison'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeInput(
        map['notifications'],
        (value) =>
            pulumi.decodeObjectList(value, UptimeAlertNotification.fromMap),
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeString),
      threshold: pulumi.decodeOptionalInput(map['threshold'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
