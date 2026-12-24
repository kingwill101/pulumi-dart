// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ping_config.dart';

/// Information required for a TCP Uptime check request.
class const TcpCheck({
  /// Contains information needed to add pings to a TCP check.
  final pulumi.Input<PingConfig?>? pingConfig,

  /// The TCP port on the server against which to run the check. Will be combined with host (specified within the monitored_resource) to construct the full URL. Required.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pingConfig':
          ?pulumi.Input.mapOptionalInputValue<PingConfig, Map<String, dynamic>>(
            pingConfig,
            (value) => value.toMap(),
          ),
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pingConfig: pulumi.decodeOptionalObjectInput(
        map['pingConfig'],
        PingConfig.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
