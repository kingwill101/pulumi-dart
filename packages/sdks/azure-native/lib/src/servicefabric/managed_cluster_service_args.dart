// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabric_managed_cluster_service_args_doc}
/// The set of arguments for ManagedClusterService.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_managed_cluster_service_args_doc}
class const ManagedClusterServiceArgs({
  /// The name of the application resource.
  required final pulumi.Input<String> applicationName,

  /// The name of the cluster resource.
  required final pulumi.Input<String> clusterName,

  /// Resource location depends on the parent resource.
  final pulumi.Input<String?>? location,

  /// The service resource properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service resource in the format of {applicationName}~{serviceName}.
  final pulumi.Input<String?>? serviceName,

  /// Azure resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'clusterName': clusterName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'serviceName': ?serviceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
