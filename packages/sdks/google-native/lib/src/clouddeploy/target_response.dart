// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_cluster_response.dart';
import 'cloud_run_location_response.dart';
import 'execution_config_response.dart';
import 'gke_cluster_response.dart';
import 'multi_target_response.dart';

/// A `Target` resource in the Cloud Deploy API. A `Target` defines a location to which a Skaffold configuration can be deployed.
class const TargetResponse({
  /// Optional. User annotations. These attributes can only be set and used by the user, and not by Cloud Deploy. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  required final pulumi.Input<Map<String, String>> annotations,

  /// Optional. Information specifying an Anthos Cluster.
  required final pulumi.Input<AnthosClusterResponse> anthosCluster,

  /// Time at which the `Target` was created.
  required final pulumi.Input<String> createTime,

  /// Optional. The deploy parameters to use for this target.
  required final pulumi.Input<Map<String, String>> deployParameters,

  /// Optional. Description of the `Target`. Max length is 255 characters.
  required final pulumi.Input<String> description,

  /// Optional. This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  required final pulumi.Input<String> etag,

  /// Configurations for all execution that relates to this `Target`. Each `ExecutionEnvironmentUsage` value may only be used in a single configuration; using the same value multiple times is an error. When one or more configurations are specified, they must include the `RENDER` and `DEPLOY` `ExecutionEnvironmentUsage` values. When no configurations are specified, execution will use the default specified in `DefaultPool`.
  required final pulumi.Input<List<ExecutionConfigResponse>> executionConfigs,

  /// Optional. Information specifying a GKE Cluster.
  required final pulumi.Input<GkeClusterResponse> gke,

  /// Optional. Labels are attributes that can be set and used by both the user and by Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  required final pulumi.Input<Map<String, String>> labels,

  /// Optional. Information specifying a multiTarget.
  required final pulumi.Input<MultiTargetResponse> multiTarget,

  /// Optional. Name of the `Target`. Format is `projects/{project}/locations/{location}/targets/a-z{0,62}`.
  required final pulumi.Input<String> name,

  /// Optional. Whether or not the `Target` requires approval.
  required final pulumi.Input<bool> requireApproval,

  /// Optional. Information specifying a Cloud Run deployment target.
  required final pulumi.Input<CloudRunLocationResponse> run,

  /// Resource id of the `Target`.
  required final pulumi.Input<String> targetId,

  /// Unique identifier of the `Target`.
  required final pulumi.Input<String> uid,

  /// Most recent time at which the `Target` was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'anthosCluster':
          pulumi.Input.mapInputValue<
            AnthosClusterResponse,
            Map<String, dynamic>
          >(anthosCluster, (value) => value.toMap()),
      'createTime': createTime,
      'deployParameters': deployParameters,
      'description': description,
      'etag': etag,
      'executionConfigs':
          pulumi.Input.mapInputValue<
            List<ExecutionConfigResponse>,
            List<Map<String, dynamic>>
          >(
            executionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ExecutionConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gke':
          pulumi.Input.mapInputValue<GkeClusterResponse, Map<String, dynamic>>(
            gke,
            (value) => value.toMap(),
          ),
      'labels': labels,
      'multiTarget':
          pulumi.Input.mapInputValue<MultiTargetResponse, Map<String, dynamic>>(
            multiTarget,
            (value) => value.toMap(),
          ),
      'name': name,
      'requireApproval': requireApproval,
      'run':
          pulumi.Input.mapInputValue<
            CloudRunLocationResponse,
            Map<String, dynamic>
          >(run, (value) => value.toMap()),
      'targetId': targetId,
      'uid': uid,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      anthosCluster: pulumi.decodeObjectInput(
        map['anthosCluster'],
        AnthosClusterResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deployParameters: pulumi.decodeInput(
        map['deployParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      executionConfigs: pulumi.decodeInput(
        map['executionConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ExecutionConfigResponse.fromMap),
      ),
      gke: pulumi.decodeObjectInput(map['gke'], GkeClusterResponse.fromMap),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      multiTarget: pulumi.decodeObjectInput(
        map['multiTarget'],
        MultiTargetResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requireApproval: pulumi.decodeInput(
        map['requireApproval'],
        pulumi.decodeBool,
      ),
      run: pulumi.decodeObjectInput(
        map['run'],
        CloudRunLocationResponse.fromMap,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
