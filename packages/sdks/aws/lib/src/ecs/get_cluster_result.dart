// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_service_connect_default.dart';
import 'get_cluster_setting.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// ARN of the ECS Cluster
  final String? arn,
  final String? clusterName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Number of pending tasks for the ECS Cluster
  final int? pendingTasksCount,
  final String? region,

  /// Number of registered container instances for the ECS Cluster
  final int? registeredContainerInstancesCount,

  /// Number of running tasks for the ECS Cluster
  final int? runningTasksCount,

  /// Default Service Connect namespace
  final List<GetClusterServiceConnectDefault>? serviceConnectDefaults,

  /// Settings associated with the ECS Cluster
  final List<GetClusterSetting>? settings,

  /// Status of the ECS Cluster
  final String? status,

  /// Key-value map of resource tags
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterName': ?clusterName,
      'id': ?id,
      'pendingTasksCount': ?pendingTasksCount,
      'region': ?region,
      'registeredContainerInstancesCount': ?registeredContainerInstancesCount,
      'runningTasksCount': ?runningTasksCount,
      'serviceConnectDefaults': ?switch (serviceConnectDefaults) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterServiceConnectDefault,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'settings': ?switch (settings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetClusterSetting, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      pendingTasksCount: pulumi.decodeOptional(
        map['pendingTasksCount'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registeredContainerInstancesCount: pulumi.decodeOptional(
        map['registeredContainerInstancesCount'],
        pulumi.decodeInt,
      ),
      runningTasksCount: pulumi.decodeOptional(
        map['runningTasksCount'],
        pulumi.decodeInt,
      ),
      serviceConnectDefaults: pulumi.decodeOptional(
        map['serviceConnectDefaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterServiceConnectDefault.fromMap,
        ),
      ),
      settings: pulumi.decodeOptional(
        map['settings'],
        (value) => pulumi.decodeObjectList(value, GetClusterSetting.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
