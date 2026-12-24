// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkConnectionMonitorTestConfigurationTcpConfiguration({
  /// The destination port behavior for the TCP connection. Possible values are `None` and `ListenIfAvailable`.
  final pulumi.Input<String?>? destinationPortBehavior,

  /// The port for the TCP connection.
  required final pulumi.Input<int> port,

  /// Should path evaluation with trace route be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? traceRouteEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPortBehavior': ?destinationPortBehavior,
      'port': port,
      'traceRouteEnabled': ?traceRouteEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPortBehavior: pulumi.decodeOptionalInput(
        map['destinationPortBehavior'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      traceRouteEnabled: pulumi.decodeOptionalInput(
        map['traceRouteEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
