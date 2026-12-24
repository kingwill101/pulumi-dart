// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabric_get_managed_az_resiliency_status_args_doc}
/// Arguments for getManagedAzResiliencyStatus.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_get_managed_az_resiliency_status_args_doc}
class const GetManagedAzResiliencyStatusArgs({
  /// The name of the cluster resource.
  required final pulumi.Input<String> clusterName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
