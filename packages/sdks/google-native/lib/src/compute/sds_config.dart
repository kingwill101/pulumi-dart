// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grpc_service_config.dart';

/// [Deprecated] The configuration to access the SDS server. The configuration to access the SDS server.
class const SdsConfig({
  /// The configuration to access the SDS server over GRPC.
  final pulumi.Input<GrpcServiceConfig?>? grpcServiceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grpcServiceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GrpcServiceConfig,
            Map<String, dynamic>
          >(grpcServiceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcServiceConfig: pulumi.decodeOptionalObjectInput(
        map['grpcServiceConfig'],
        GrpcServiceConfig.fromMap,
      ),
    );
  }
}
