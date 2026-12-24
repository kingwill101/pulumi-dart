// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_confluent_get_organization_cluster_by_id_args_doc}
/// Arguments for getOrganizationClusterById.
/// {@endtemplate}
/// {@macro pulumi_confluent_get_organization_cluster_by_id_args_doc}
class const GetOrganizationClusterByIdArgs({
  /// Confluent kafka or schema registry cluster id
  required final pulumi.Input<String> clusterId,

  /// Confluent environment id
  required final pulumi.Input<String> environmentId,

  /// Organization resource name
  required final pulumi.Input<String> organizationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'environmentId': environmentId,
      'organizationName': organizationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
