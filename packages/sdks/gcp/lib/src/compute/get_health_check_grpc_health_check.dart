// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHealthCheckGrpcHealthCheck({
  /// The gRPC service name for the health check.
  /// The value of grpcServiceName has the following meanings by convention:
  /// - Empty serviceName means the overall status of all services at the backend.
  /// - Non-empty serviceName means the health of that gRPC service, as defined by the owner of the service.
  /// The grpcServiceName can only be ASCII.
  required final pulumi.Input<String> grpcServiceName,

  /// The port number for the health check request.
  /// Must be specified if portName and portSpecification are not set
  /// or if portSpecification is USE_FIXED_PORT. Valid values are 1 through 65535.
  required final pulumi.Input<int> port,

  /// Port name as defined in InstanceGroup#NamedPort#name. If both port and
  /// portName are defined, port takes precedence.
  required final pulumi.Input<String> portName,

  /// Specifies how port is selected for health checking, can be one of the
  /// following values:
  ///
  /// * 'USE_FIXED_PORT': The port number in 'port' is used for health checking.
  ///
  /// * 'USE_NAMED_PORT': The 'portName' is used for health checking.
  ///
  /// * 'USE_SERVING_PORT': For NetworkEndpointGroup, the port specified for each
  /// network endpoint is used for health checking. For other backends, the
  /// port or named port specified in the Backend Service is used for health
  /// checking.
  ///
  /// If not specified, gRPC health check follows behavior specified in 'port' and
  /// 'portName' fields. Possible values: ["USE_FIXED_PORT", "USE_NAMED_PORT", "USE_SERVING_PORT"]
  required final pulumi.Input<String> portSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcServiceName': grpcServiceName,
      'port': port,
      'portName': portName,
      'portSpecification': portSpecification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcServiceName: pulumi.decodeInput(
        map['grpcServiceName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      portName: pulumi.decodeInput(map['portName'], pulumi.decodeString),
      portSpecification: pulumi.decodeInput(
        map['portSpecification'],
        pulumi.decodeString,
      ),
    );
  }
}
