// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_service_deployment_version_public_endpoint_health_check.dart';

class const ContainerServiceDeploymentVersionPublicEndpoint({
  /// Name of the container for the endpoint.
  required final pulumi.Input<String> containerName,

  /// Port of the container to which traffic is forwarded to.
  required final pulumi.Input<int> containerPort,

  /// Configuration block that describes the health check configuration of the container. See below.
  required final pulumi.Input<
    ContainerServiceDeploymentVersionPublicEndpointHealthCheck
  >
  healthCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'containerPort': containerPort,
      'healthCheck':
          pulumi.Input.mapInputValue<
            ContainerServiceDeploymentVersionPublicEndpointHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerPort: pulumi.decodeInput(map['containerPort'], pulumi.decodeInt),
      healthCheck: pulumi.decodeObjectInput(
        map['healthCheck'],
        ContainerServiceDeploymentVersionPublicEndpointHealthCheck.fromMap,
      ),
    );
  }
}
