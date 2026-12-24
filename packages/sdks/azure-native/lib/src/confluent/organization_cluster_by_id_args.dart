// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_status_entity.dart';
import 'sccluster_spec_entity.dart';
import 'scmetadata_entity.dart';

/// {@template pulumi_confluent_organization_cluster_by_id_args_doc}
/// The set of arguments for OrganizationClusterById.
/// {@endtemplate}
/// {@macro pulumi_confluent_organization_cluster_by_id_args_doc}
class const OrganizationClusterByIdArgs({
  /// Confluent kafka or schema registry cluster id
  final pulumi.Input<String?>? clusterId,

  /// Confluent environment id
  required final pulumi.Input<String> environmentId,

  /// Type of cluster
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<SCMetadataEntity?>? metadata,

  /// Organization resource name
  required final pulumi.Input<String> organizationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specification of the cluster
  final pulumi.Input<SCClusterSpecEntity?>? spec,

  /// Specification of the cluster status
  final pulumi.Input<ClusterStatusEntity?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'environmentId': environmentId,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            SCMetadataEntity,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'organizationName': organizationName,
      'resourceGroupName': resourceGroupName,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            SCClusterSpecEntity,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStatusEntity,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        SCMetadataEntity.fromMap,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        SCClusterSpecEntity.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ClusterStatusEntity.fromMap,
      ),
    );
  }
}
