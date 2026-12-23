// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class MonitorAlertAlertsSlack {
  /// The Slack channel to send alerts to
  final pulumi.Input<String> channel;
  /// The webhook URL for Slack This value is stored in state; use `urlWo` to avoid that.
  final pulumi.Input<String?>? url;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The webhook URL for Slack as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? urlWo;
  /// Version of `urlWo`. Required with it; change this value to send a new value.
  final pulumi.Input<int?>? urlWoVersion;

  /// Creates a new [MonitorAlertAlertsSlack].
  /// [channel] The Slack channel to send alerts to
  /// [url] The webhook URL for Slack This value is stored in state; use `urlWo` to avoid that.
  /// [urlWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [urlWoVersion] Version of `urlWo`. Required with it; change this value to send a new value.
  const MonitorAlertAlertsSlack({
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

  factory MonitorAlertAlertsSlack.fromMap(Map<String, dynamic> map) {
    return MonitorAlertAlertsSlack(
      channel: pulumi.Input.fromValue(map['channel'] as String),
      url: (() { final guardedValue = map['url']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      urlWo: (() { final guardedValue = map['urlWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      urlWoVersion: (() { final guardedValue = map['urlWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
