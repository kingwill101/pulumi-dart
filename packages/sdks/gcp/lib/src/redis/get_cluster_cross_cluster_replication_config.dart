// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cross_cluster_replication_config_membership.dart';
import 'get_cluster_cross_cluster_replication_config_primary_cluster.dart';
import 'get_cluster_cross_cluster_replication_config_secondary_cluster.dart';

class const GetClusterCrossClusterReplicationConfig({
  /// The role of the cluster in cross cluster replication. Supported values are:
  ///
  /// 1. 'CLUSTER_ROLE_UNSPECIFIED': This is an independent cluster that has never participated in cross cluster replication. It allows both reads and writes.
  ///
  /// 1. 'NONE': This is an independent cluster that previously participated in cross cluster replication(either as a 'PRIMARY' or 'SECONDARY' cluster). It allows both reads and writes.
  ///
  /// 1. 'PRIMARY': This cluster serves as the replication source for secondary clusters that are replicating from it. Any data written to it is automatically replicated to its secondary clusters. It allows both reads and writes.
  ///
  /// 1. 'SECONDARY': This cluster replicates data from the primary cluster. It allows only reads. Possible values: ["CLUSTER_ROLE_UNSPECIFIED", "NONE", "PRIMARY", "SECONDARY"]
  required final pulumi.Input<String> clusterRole,

  /// An output only view of all the member clusters participating in cross cluster replication. This field is populated for all the member clusters irrespective of their cluster role.
  required final pulumi.Input<
    List<GetClusterCrossClusterReplicationConfigMembership>
  >
  memberships,

  /// Details of the primary cluster that is used as the replication source for this secondary cluster. This is allowed to be set only for clusters whose cluster role is of type 'SECONDARY'.
  required final pulumi.Input<
    List<GetClusterCrossClusterReplicationConfigPrimaryCluster>
  >
  primaryClusters,

  /// List of secondary clusters that are replicating from this primary cluster. This is allowed to be set only for clusters whose cluster role is of type 'PRIMARY'.
  required final pulumi.Input<
    List<GetClusterCrossClusterReplicationConfigSecondaryCluster>
  >
  secondaryClusters,

  /// The last time cross cluster replication config was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterRole': clusterRole,
      'memberships':
          pulumi.Input.mapInputValue<
            List<GetClusterCrossClusterReplicationConfigMembership>,
            List<Map<String, dynamic>>
          >(
            memberships,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterCrossClusterReplicationConfigMembership,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryClusters':
          pulumi.Input.mapInputValue<
            List<GetClusterCrossClusterReplicationConfigPrimaryCluster>,
            List<Map<String, dynamic>>
          >(
            primaryClusters,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterCrossClusterReplicationConfigPrimaryCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryClusters':
          pulumi.Input.mapInputValue<
            List<GetClusterCrossClusterReplicationConfigSecondaryCluster>,
            List<Map<String, dynamic>>
          >(
            secondaryClusters,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterCrossClusterReplicationConfigSecondaryCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterRole: pulumi.decodeInput(map['clusterRole'], pulumi.decodeString),
      memberships: pulumi.decodeInput(
        map['memberships'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterCrossClusterReplicationConfigMembership.fromMap,
        ),
      ),
      primaryClusters: pulumi.decodeInput(
        map['primaryClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterCrossClusterReplicationConfigPrimaryCluster.fromMap,
        ),
      ),
      secondaryClusters: pulumi.decodeInput(
        map['secondaryClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterCrossClusterReplicationConfigSecondaryCluster.fromMap,
        ),
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
