// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabric_get_managed_cluster_application_type_args_doc}
/// Arguments for getManagedClusterApplicationType.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_get_managed_cluster_application_type_args_doc}
class const GetManagedClusterApplicationTypeArgs({
  /// The name of the application type name resource.
  required final pulumi.Input<String> applicationTypeName,

  /// The name of the cluster resource.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationTypeName': applicationTypeName,
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationTypeName: pulumi.decodeInput(
        map['applicationTypeName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
