// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ping_config_response.dart';

/// Information required for a TCP Uptime check request.
class const TcpCheckResponse({
  /// Contains information needed to add pings to a TCP check.
  required final pulumi.Input<PingConfigResponse> pingConfig,

  /// The TCP port on the server against which to run the check. Will be combined with host (specified within the monitored_resource) to construct the full URL. Required.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pingConfig':
          pulumi.Input.mapInputValue<PingConfigResponse, Map<String, dynamic>>(
            pingConfig,
            (value) => value.toMap(),
          ),
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pingConfig: pulumi.decodeObjectInput(
        map['pingConfig'],
        PingConfigResponse.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
