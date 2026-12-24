// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_connection_tunnel2_log_options_cloudwatch_log_options.dart';

class const VpnConnectionTunnel2LogOptions({
  /// Options for sending VPN tunnel logs to CloudWatch. See CloudWatch Log Options below for more details.
  final pulumi.Input<VpnConnectionTunnel2LogOptionsCloudwatchLogOptions?>?
  cloudwatchLogOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VpnConnectionTunnel2LogOptionsCloudwatchLogOptions,
            Map<String, dynamic>
          >(cloudwatchLogOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogOptions'],
        VpnConnectionTunnel2LogOptionsCloudwatchLogOptions.fromMap,
      ),
    );
  }
}
