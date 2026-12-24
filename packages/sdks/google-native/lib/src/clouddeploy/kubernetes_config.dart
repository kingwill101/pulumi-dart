// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_service_mesh.dart';
import 'service_networking.dart';

/// KubernetesConfig contains the Kubernetes runtime configuration.
class const KubernetesConfig({
  /// Kubernetes Gateway API service mesh configuration.
  final pulumi.Input<GatewayServiceMesh?>? gatewayServiceMesh,

  /// Kubernetes Service networking configuration.
  final pulumi.Input<ServiceNetworking?>? serviceNetworking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayServiceMesh':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayServiceMesh,
            Map<String, dynamic>
          >(gatewayServiceMesh, (value) => value.toMap()),
      'serviceNetworking':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNetworking,
            Map<String, dynamic>
          >(serviceNetworking, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayServiceMesh: pulumi.decodeOptionalObjectInput(
        map['gatewayServiceMesh'],
        GatewayServiceMesh.fromMap,
      ),
      serviceNetworking: pulumi.decodeOptionalObjectInput(
        map['serviceNetworking'],
        ServiceNetworking.fromMap,
      ),
    );
  }
}
