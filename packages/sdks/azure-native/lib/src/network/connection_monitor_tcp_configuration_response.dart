// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the TCP configuration.
class const ConnectionMonitorTcpConfigurationResponse({
  /// Destination port behavior.
  final pulumi.Input<String?>? destinationPortBehavior,

  /// Value indicating whether path evaluation with trace route should be disabled.
  final pulumi.Input<bool?>? disableTraceRoute,

  /// The port to connect to.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPortBehavior': ?destinationPortBehavior,
      'disableTraceRoute': ?disableTraceRoute,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPortBehavior: pulumi.decodeOptionalInput(
        map['destinationPortBehavior'],
        pulumi.decodeString,
      ),
      disableTraceRoute: pulumi.decodeOptionalInput(
        map['disableTraceRoute'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
