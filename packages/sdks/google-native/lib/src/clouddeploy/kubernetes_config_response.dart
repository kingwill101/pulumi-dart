// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_service_mesh_response.dart';
import 'service_networking_response.dart';

/// KubernetesConfig contains the Kubernetes runtime configuration.
class const KubernetesConfigResponse({
  /// Kubernetes Gateway API service mesh configuration.
  required final pulumi.Input<GatewayServiceMeshResponse> gatewayServiceMesh,

  /// Kubernetes Service networking configuration.
  required final pulumi.Input<ServiceNetworkingResponse> serviceNetworking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayServiceMesh':
          pulumi.Input.mapInputValue<
            GatewayServiceMeshResponse,
            Map<String, dynamic>
          >(gatewayServiceMesh, (value) => value.toMap()),
      'serviceNetworking':
          pulumi.Input.mapInputValue<
            ServiceNetworkingResponse,
            Map<String, dynamic>
          >(serviceNetworking, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayServiceMesh: pulumi.decodeObjectInput(
        map['gatewayServiceMesh'],
        GatewayServiceMeshResponse.fromMap,
      ),
      serviceNetworking: pulumi.decodeObjectInput(
        map['serviceNetworking'],
        ServiceNetworkingResponse.fromMap,
      ),
    );
  }
}
