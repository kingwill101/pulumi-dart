// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class UptimeAlertNotificationSlack {
  /// The Slack channel to send alerts to.
  final pulumi.Input<String> channel;
  /// The webhook URL for Slack. Stored in the Terraform state; use `urlWo` to avoid that. One of `url` or `urlWo` is required.
  final pulumi.Input<String?>? url;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The webhook URL for Slack, as a write-only argument that is never stored in the Terraform state. Requires Terraform 1.11 or later and `urlWoVersion`. Conflicts with `url`.
  final pulumi.Input<String?>? urlWo;
  /// An integer version of `urlWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  final pulumi.Input<int?>? urlWoVersion;

  /// Creates a new [UptimeAlertNotificationSlack].
  /// [channel] The Slack channel to send alerts to.
  /// [url] The webhook URL for Slack. Stored in the Terraform state; use `urlWo` to avoid that. One of `url` or `urlWo` is required.
  /// [urlWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [urlWoVersion] An integer version of `urlWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  const UptimeAlertNotificationSlack({
    required this.channel,
    this.url,
    this.urlWo,
    this.urlWoVersion,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'url': ?url,
      'urlWo': ?urlWo,
      'urlWoVersion': ?urlWoVersion,
    };
  }

  factory UptimeAlertNotificationSlack.fromMap(Map<String, dynamic> map) {
    return UptimeAlertNotificationSlack(
      channel: pulumi.Input.fromValue(map['channel'] as String),
      url: (() { final guardedValue = map['url']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      urlWo: (() { final guardedValue = map['urlWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      urlWoVersion: (() { final guardedValue = map['urlWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
