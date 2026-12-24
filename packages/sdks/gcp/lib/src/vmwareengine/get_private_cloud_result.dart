// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_private_cloud_hcx.dart';
import 'get_private_cloud_management_cluster.dart';
import 'get_private_cloud_network_config.dart';
import 'get_private_cloud_nsx.dart';
import 'get_private_cloud_vcenter.dart';

/// Result data returned by getPrivateCloud.
class const GetPrivateCloudResult({
  final String? createTime,
  final String? deleteTime,
  final int? deletionDelayHours,
  final String? deletionPolicy,
  final String? description,
  final String? expireTime,
  final List<GetPrivateCloudHcx>? hcxes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final List<GetPrivateCloudManagementCluster>? managementClusters,
  final String? name,
  final List<GetPrivateCloudNetworkConfig>? networkConfigs,
  final List<GetPrivateCloudNsx>? nsxes,
  final String? project,
  final bool? sendDeletionDelayHoursIfZero,
  final String? state,
  final String? type,
  final String? uid,
  final String? updateTime,
  final List<GetPrivateCloudVcenter>? vcenters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'deletionDelayHours': ?deletionDelayHours,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'expireTime': ?expireTime,
      'hcxes': ?switch (hcxes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPrivateCloudHcx, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'managementClusters': ?switch (managementClusters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPrivateCloudManagementCluster,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networkConfigs': ?switch (networkConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPrivateCloudNetworkConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nsxes': ?switch (nsxes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPrivateCloudNsx, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
      'sendDeletionDelayHoursIfZero': ?sendDeletionDelayHoursIfZero,
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'vcenters': ?switch (vcenters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPrivateCloudVcenter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      deletionDelayHours: pulumi.decodeOptional(
        map['deletionDelayHours'],
        pulumi.decodeInt,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      hcxes: pulumi.decodeOptional(
        map['hcxes'],
        (value) => pulumi.decodeObjectList(value, GetPrivateCloudHcx.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementClusters: pulumi.decodeOptional(
        map['managementClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementCluster.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfigs: pulumi.decodeOptional(
        map['networkConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudNetworkConfig.fromMap,
        ),
      ),
      nsxes: pulumi.decodeOptional(
        map['nsxes'],
        (value) => pulumi.decodeObjectList(value, GetPrivateCloudNsx.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      sendDeletionDelayHoursIfZero: pulumi.decodeOptional(
        map['sendDeletionDelayHoursIfZero'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vcenters: pulumi.decodeOptional(
        map['vcenters'],
        (value) =>
            pulumi.decodeObjectList(value, GetPrivateCloudVcenter.fromMap),
      ),
    );
  }
}
