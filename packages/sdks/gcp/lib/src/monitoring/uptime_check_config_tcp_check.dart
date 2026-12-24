// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uptime_check_config_tcp_check_ping_config.dart';

class const UptimeCheckConfigTcpCheck({
  /// Contains information needed to add pings to a TCP check.
  /// Structure is documented below.
  final pulumi.Input<UptimeCheckConfigTcpCheckPingConfig?>? pingConfig,

  /// The port to the page to run the check against. Will be combined with host (specified within the `monitoredResource`) to construct the full URL.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            UptimeCheckConfigTcpCheckPingConfig,
            Map<String, dynamic>
          >(pingConfig, (value) => value.toMap()),
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pingConfig: pulumi.decodeOptionalObjectInput(
        map['pingConfig'],
        UptimeCheckConfigTcpCheckPingConfig.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
