// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_service_config_response.dart';

/// [Deprecated] The configuration to access the SDS server. The configuration to access the SDS server.
class const SdsConfigResponse({
  /// The configuration to access the SDS server over GRPC.
  required final pulumi.Input<GrpcServiceConfigResponse> grpcServiceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcServiceConfig':
          pulumi.Input.mapInputValue<
            GrpcServiceConfigResponse,
            Map<String, dynamic>
          >(grpcServiceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcServiceConfig: pulumi.decodeObjectInput(
        map['grpcServiceConfig'],
        GrpcServiceConfigResponse.fromMap,
      ),
    );
  }
}
