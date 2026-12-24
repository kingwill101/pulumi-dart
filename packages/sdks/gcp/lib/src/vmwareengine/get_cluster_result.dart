// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_autoscaling_setting.dart';
import 'get_cluster_datastore_mount_config.dart';
import 'get_cluster_node_type_config.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  final List<GetClusterAutoscalingSetting>? autoscalingSettings,
  final String? createTime,
  final List<GetClusterDatastoreMountConfig>? datastoreMountConfigs,
  final String? deletionPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? management,
  final String? name,
  final List<GetClusterNodeTypeConfig>? nodeTypeConfigs,
  final String? parent,
  final String? state,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSettings': ?switch (autoscalingSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterAutoscalingSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'datastoreMountConfigs': ?switch (datastoreMountConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterDatastoreMountConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'id': ?id,
      'management': ?management,
      'name': ?name,
      'nodeTypeConfigs': ?switch (nodeTypeConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterNodeTypeConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'parent': ?parent,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSettings: pulumi.decodeOptional(
        map['autoscalingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterAutoscalingSetting.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      datastoreMountConfigs: pulumi.decodeOptional(
        map['datastoreMountConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterDatastoreMountConfig.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      management: pulumi.decodeOptional(map['management'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeTypeConfigs: pulumi.decodeOptional(
        map['nodeTypeConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterNodeTypeConfig.fromMap),
      ),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
