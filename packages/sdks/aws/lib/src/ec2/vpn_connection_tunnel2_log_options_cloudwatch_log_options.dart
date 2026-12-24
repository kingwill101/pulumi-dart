// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnConnectionTunnel2LogOptionsCloudwatchLogOptions({
  /// Whether to enable the BGP logging feature. The default is `false`.
  final pulumi.Input<bool?>? bgpLogEnabled,

  /// ARN of the CloudWatch log group to send BGP logs to.
  final pulumi.Input<String?>? bgpLogGroupArn,

  /// Set BGP log format. Default format is JSON. Possible values are: `json` and `text`. The default is `json`.
  final pulumi.Input<String?>? bgpLogOutputFormat,

  /// Whether to enable the VPN tunnel logging feature. The default is `false`.
  final pulumi.Input<bool?>? logEnabled,

  /// ARN of the CloudWatch log group to send logs to.
  final pulumi.Input<String?>? logGroupArn,

  /// Set log format. Default format is JSON. Possible values are: `json` and `text`. The default is `json`.
  final pulumi.Input<String?>? logOutputFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpLogEnabled': ?bgpLogEnabled,
      'bgpLogGroupArn': ?bgpLogGroupArn,
      'bgpLogOutputFormat': ?bgpLogOutputFormat,
      'logEnabled': ?logEnabled,
      'logGroupArn': ?logGroupArn,
      'logOutputFormat': ?logOutputFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpLogEnabled: pulumi.decodeOptionalInput(
        map['bgpLogEnabled'],
        pulumi.decodeBool,
      ),
      bgpLogGroupArn: pulumi.decodeOptionalInput(
        map['bgpLogGroupArn'],
        pulumi.decodeString,
      ),
      bgpLogOutputFormat: pulumi.decodeOptionalInput(
        map['bgpLogOutputFormat'],
        pulumi.decodeString,
      ),
      logEnabled: pulumi.decodeOptionalInput(
        map['logEnabled'],
        pulumi.decodeBool,
      ),
      logGroupArn: pulumi.decodeOptionalInput(
        map['logGroupArn'],
        pulumi.decodeString,
      ),
      logOutputFormat: pulumi.decodeOptionalInput(
        map['logOutputFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
