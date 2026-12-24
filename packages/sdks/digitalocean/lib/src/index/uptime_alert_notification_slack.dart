// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UptimeAlertNotificationSlack({
  /// The Slack channel to send alerts to.
  required final pulumi.Input<String> channel,

  /// The webhook URL for Slack. Stored in the Terraform state; use `urlWo` to avoid that. One of `url` or `urlWo` is required.
  final pulumi.Input<String?>? url,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The webhook URL for Slack, as a write-only argument that is never stored in the Terraform state. Requires Terraform 1.11 or later and `urlWoVersion`. Conflicts with `url`.
  final pulumi.Input<String?>? urlWo,

  /// An integer version of `urlWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  final pulumi.Input<int?>? urlWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'url': ?url,
      'urlWo': ?urlWo,
      'urlWoVersion': ?urlWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      urlWo: pulumi.decodeOptionalInput(map['urlWo'], pulumi.decodeString),
      urlWoVersion: pulumi.decodeOptionalInput(
        map['urlWoVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
