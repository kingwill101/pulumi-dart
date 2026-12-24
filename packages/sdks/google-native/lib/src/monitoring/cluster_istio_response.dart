// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Istio service scoped to a single Kubernetes cluster. Learn more at https://istio.io. Clusters running OSS Istio will have their services ingested as this type.
class const ClusterIstioResponse({
  /// The name of the Kubernetes cluster in which this Istio service is defined. Corresponds to the cluster_name resource label in k8s_cluster resources.
  required final pulumi.Input<String> clusterName,

  /// The location of the Kubernetes cluster in which this Istio service is defined. Corresponds to the location resource label in k8s_cluster resources.
  required final pulumi.Input<String> location,

  /// The name of the Istio service underlying this service. Corresponds to the destination_service_name metric label in Istio metrics.
  required final pulumi.Input<String> serviceName,

  /// The namespace of the Istio service underlying this service. Corresponds to the destination_service_namespace metric label in Istio metrics.
  required final pulumi.Input<String> serviceNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'location': location,
      'serviceName': serviceName,
      'serviceNamespace': serviceNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceNamespace: pulumi.decodeInput(
        map['serviceNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
