// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GRPCAction describes an action involving a GRPC port.
class const GRPCActionResponse({
  /// Port number of the gRPC service. Number must be in the range 1 to 65535.
  required final pulumi.Input<int> port,

  /// Service is the name of the service to place in the gRPC HealthCheckRequest. If this is not specified, the default behavior is defined by gRPC.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
