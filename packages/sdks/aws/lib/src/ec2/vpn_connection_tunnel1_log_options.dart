// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_connection_tunnel1_log_options_cloudwatch_log_options.dart';

class const VpnConnectionTunnel1LogOptions({
  /// Options for sending VPN tunnel logs to CloudWatch. See CloudWatch Log Options below for more details.
  final pulumi.Input<VpnConnectionTunnel1LogOptionsCloudwatchLogOptions?>?
  cloudwatchLogOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VpnConnectionTunnel1LogOptionsCloudwatchLogOptions,
            Map<String, dynamic>
          >(cloudwatchLogOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogOptions'],
        VpnConnectionTunnel1LogOptionsCloudwatchLogOptions.fromMap,
      ),
    );
  }
}
