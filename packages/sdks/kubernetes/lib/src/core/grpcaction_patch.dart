// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GRPCAction specifies an action involving a GRPC service.
class const GRPCActionPatch({
  /// mode specifies the connection mode for the gRPC health probe. Set to "TLS" to use TLS without certificate verification. Set to "Plaintext" to use a plaintext (insecure) connection explicitly. If not specified, the probe uses a plaintext (insecure) connection.
  final pulumi.Input<String?>? mode,

  /// Port number of the gRPC service. Number must be in the range 1 to 65535.
  final pulumi.Input<int?>? port,

  /// Service is the name of the service to place in the gRPC HealthCheckRequest (see https://github.com/grpc/grpc/blob/master/doc/health-checking.md).
  ///
  /// If this is not specified, the default behavior is defined by gRPC.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'port': ?port, 'service': ?service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
