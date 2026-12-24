// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// properties for LoadBalancer health probes
class ProbePropertiesResponse {
  /// Probe interval in seconds (5-300) default 15
  final pulumi.Input<int?>? intervalInSeconds;

  /// number of consecutive probe failures before marking unhealthy (1-20) default 2
  final pulumi.Input<int?>? numberOfProbes;

  /// Port on the backend address to probe
  final pulumi.Input<int> port;

  /// Protocol for this probe: Can be Tcp or Http - Diverges from Azure where Https is also an option
  final pulumi.Input<String> protocol;

  /// For http probes, specify the request path e.g. /health
  final pulumi.Input<String?>? requestPath;

  /// Creates a new [ProbePropertiesResponse].
  /// [intervalInSeconds] Probe interval in seconds (5-300) default 15
  /// [numberOfProbes] number of consecutive probe failures before marking unhealthy (1-20) default 2
  /// [port] Port on the backend address to probe
  /// [protocol] Protocol for this probe: Can be Tcp or Http - Diverges from Azure where Https is also an option
  /// [requestPath] For http probes, specify the request path e.g. /health
  new({
    pulumi.Input<int?>? intervalInSeconds,
    pulumi.Input<int?>? numberOfProbes,
    required this.port,
    required this.protocol,
    this.requestPath,
  }) : intervalInSeconds = intervalInSeconds ?? pulumi.Input.fromValue(15),
       numberOfProbes = numberOfProbes ?? pulumi.Input.fromValue(2);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalInSeconds': ?intervalInSeconds,
      'numberOfProbes': ?numberOfProbes,
      'port': port,
      'protocol': protocol,
      'requestPath': ?requestPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      numberOfProbes: pulumi.decodeOptionalInput(
        map['numberOfProbes'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      requestPath: pulumi.decodeOptionalInput(
        map['requestPath'],
        pulumi.decodeString,
      ),
    );
  }
}
