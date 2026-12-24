// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_fabric_cluster_properties_response.dart';

/// Properties specific to the Backend Type.
class const BackendPropertiesResponse({
  /// Backend Service Fabric Cluster Properties
  final pulumi.Input<BackendServiceFabricClusterPropertiesResponse?>?
  serviceFabricCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceFabricCluster':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceFabricClusterPropertiesResponse,
            Map<String, dynamic>
          >(serviceFabricCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceFabricCluster: pulumi.decodeOptionalObjectInput(
        map['serviceFabricCluster'],
        BackendServiceFabricClusterPropertiesResponse.fromMap,
      ),
    );
  }
}
