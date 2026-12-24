// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_cluster_response.dart';
import 'cloud_run_location_response.dart';
import 'execution_config_response.dart';
import 'gke_cluster_response.dart';
import 'multi_target_response.dart';

/// Result data returned by getTarget.
class const GetTargetResult({
  /// Optional. User annotations. These attributes can only be set and used by the user, and not by Cloud Deploy. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  final Map<String, String>? annotations,

  /// Optional. Information specifying an Anthos Cluster.
  final AnthosClusterResponse? anthosCluster,

  /// Time at which the `Target` was created.
  final String? createTime,

  /// Optional. The deploy parameters to use for this target.
  final Map<String, String>? deployParameters,

  /// Optional. Description of the `Target`. Max length is 255 characters.
  final String? description,

  /// Optional. This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Configurations for all execution that relates to this `Target`. Each `ExecutionEnvironmentUsage` value may only be used in a single configuration; using the same value multiple times is an error. When one or more configurations are specified, they must include the `RENDER` and `DEPLOY` `ExecutionEnvironmentUsage` values. When no configurations are specified, execution will use the default specified in `DefaultPool`.
  final List<ExecutionConfigResponse>? executionConfigs,

  /// Optional. Information specifying a GKE Cluster.
  final GkeClusterResponse? gke,

  /// Optional. Labels are attributes that can be set and used by both the user and by Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  final Map<String, String>? labels,

  /// Optional. Information specifying a multiTarget.
  final MultiTargetResponse? multiTarget,

  /// Optional. Name of the `Target`. Format is `projects/{project}/locations/{location}/targets/a-z{0,62}`.
  final String? name,

  /// Optional. Whether or not the `Target` requires approval.
  final bool? requireApproval,

  /// Optional. Information specifying a Cloud Run deployment target.
  final CloudRunLocationResponse? run,

  /// Resource id of the `Target`.
  final String? targetId,

  /// Unique identifier of the `Target`.
  final String? uid,

  /// Most recent time at which the `Target` was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'anthosCluster': ?anthosCluster?.toMap(),
      'createTime': ?createTime,
      'deployParameters': ?deployParameters,
      'description': ?description,
      'etag': ?etag,
      'executionConfigs': ?switch (executionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExecutionConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'gke': ?gke?.toMap(),
      'labels': ?labels,
      'multiTarget': ?multiTarget?.toMap(),
      'name': ?name,
      'requireApproval': ?requireApproval,
      'run': ?run?.toMap(),
      'targetId': ?targetId,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      anthosCluster: pulumi.decodeNullableObject(
        map['anthosCluster'],
        AnthosClusterResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployParameters: pulumi.decodeOptional(
        map['deployParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      executionConfigs: pulumi.decodeOptional(
        map['executionConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ExecutionConfigResponse.fromMap),
      ),
      gke: pulumi.decodeNullableObject(map['gke'], GkeClusterResponse.fromMap),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      multiTarget: pulumi.decodeNullableObject(
        map['multiTarget'],
        MultiTargetResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requireApproval: pulumi.decodeOptional(
        map['requireApproval'],
        pulumi.decodeBool,
      ),
      run: pulumi.decodeNullableObject(
        map['run'],
        CloudRunLocationResponse.fromMap,
      ),
      targetId: pulumi.decodeOptional(map['targetId'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
