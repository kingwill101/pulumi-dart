// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_get_cluster_istio_service_get_cluster_istio_service_args_doc}
/// Arguments for getClusterIstioService.
/// {@endtemplate}
/// {@macro pulumi_monitoring_get_cluster_istio_service_get_cluster_istio_service_args_doc}
class const GetClusterIstioServiceArgs({
  /// The name of the Kubernetes cluster in which this Istio service
  /// is defined. Corresponds to the clusterName resource label in k8sCluster resources.
  required final pulumi.Input<String> clusterName,

  /// The location of the Kubernetes cluster in which this Istio service
  /// is defined. Corresponds to the location resource label in k8sCluster resources.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the Istio service underlying this service.
  /// Corresponds to the destinationServiceName metric label in Istio metrics.
  ///
  /// - - -
  ///
  /// Other optional fields include:
  required final pulumi.Input<String> serviceName,

  /// The namespace of the Istio service underlying this service.
  /// Corresponds to the destinationServiceNamespace metric label in Istio metrics.
  required final pulumi.Input<String> serviceNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'location': location,
      'project': ?project,
      'serviceName': serviceName,
      'serviceNamespace': serviceNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceNamespace: pulumi.decodeInput(
        map['serviceNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
