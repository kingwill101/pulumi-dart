// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_anthos_cluster.dart';
import 'target_associated_entity.dart';
import 'target_custom_target.dart';
import 'target_execution_config.dart';
import 'target_gke.dart';
import 'target_multi_target.dart';
import 'target_run.dart';

/// Input properties used for looking up and filtering Target resources.
class const TargetState({
  /// Optional. User annotations. These attributes can only be set and used by the user, and not by Google Cloud Deploy. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Information specifying an Anthos Cluster.
  final pulumi.Input<TargetAnthosCluster?>? anthosCluster,

  /// Optional. Map of entity IDs to their associated entities. Associated entities allows specifying places other than the deployment target for specific features. For example, the Gateway API canary can be configured to deploy the HTTPRoute to a different cluster(s) than the deployment cluster using associated entities. An entity ID must consist of lower-case letters, numbers, and hyphens, start with a letter and end with a letter or a number, and have a max length of 63 characters. In other words, it must match the following regex: `^a-z?$`.
  final pulumi.Input<List<TargetAssociatedEntity>?>? associatedEntities,

  /// Output only. Time at which the `Target` was created.
  final pulumi.Input<String?>? createTime,

  /// Optional. Information specifying a Custom Target.
  final pulumi.Input<TargetCustomTarget?>? customTarget,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. The deploy parameters to use for this target.
  final pulumi.Input<Map<String, String>?>? deployParameters,

  /// Optional. Description of the `Target`. Max length is 255 characters.
  final pulumi.Input<String?>? description,

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveAnnotations,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Optional. This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Configurations for all execution that relates to this `Target`. Each `ExecutionEnvironmentUsage` value may only be used in a single configuration; using the same value multiple times is an error. When one or more configurations are specified, they must include the `RENDER` and `DEPLOY` `ExecutionEnvironmentUsage` values. When no configurations are specified, execution will use the default specified in `DefaultPool`.
  final pulumi.Input<List<TargetExecutionConfig>?>? executionConfigs,

  /// Information specifying a GKE Cluster.
  final pulumi.Input<TargetGke?>? gke,

  /// Optional. Labels are attributes that can be set and used by both the user and by Google Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// Information specifying a multiTarget.
  final pulumi.Input<TargetMultiTarget?>? multiTarget,

  /// Name of the `Target`. Format is `a-z?`.
  ///
  ///
  ///
  /// - - -
  final pulumi.Input<String?>? name,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Optional. Whether or not the `Target` requires approval.
  final pulumi.Input<bool?>? requireApproval,

  /// Information specifying a Cloud Run deployment target.
  final pulumi.Input<TargetRun?>? run,

  /// Output only. Resource id of the `Target`.
  final pulumi.Input<String?>? targetId,

  /// Output only. Unique identifier of the `Target`.
  final pulumi.Input<String?>? uid,

  /// Output only. Most recent time at which the `Target` was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'anthosCluster':
          ?pulumi.Input.mapOptionalInputValue<
            TargetAnthosCluster,
            Map<String, dynamic>
          >(anthosCluster, (value) => value.toMap()),
      'associatedEntities':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetAssociatedEntity>,
            List<Map<String, dynamic>>
          >(
            associatedEntities,
            (value) =>
                pulumi.Input.encodeList<
                  TargetAssociatedEntity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'customTarget':
          ?pulumi.Input.mapOptionalInputValue<
            TargetCustomTarget,
            Map<String, dynamic>
          >(customTarget, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'deployParameters': ?deployParameters,
      'description': ?description,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'executionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetExecutionConfig>,
            List<Map<String, dynamic>>
          >(
            executionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  TargetExecutionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gke':
          ?pulumi.Input.mapOptionalInputValue<TargetGke, Map<String, dynamic>>(
            gke,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'location': ?location,
      'multiTarget':
          ?pulumi.Input.mapOptionalInputValue<
            TargetMultiTarget,
            Map<String, dynamic>
          >(multiTarget, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'requireApproval': ?requireApproval,
      'run':
          ?pulumi.Input.mapOptionalInputValue<TargetRun, Map<String, dynamic>>(
            run,
            (value) => value.toMap(),
          ),
      'targetId': ?targetId,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      anthosCluster: pulumi.decodeOptionalObjectInput(
        map['anthosCluster'],
        TargetAnthosCluster.fromMap,
      ),
      associatedEntities: pulumi.decodeOptionalInput(
        map['associatedEntities'],
        (value) =>
            pulumi.decodeObjectList(value, TargetAssociatedEntity.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      customTarget: pulumi.decodeOptionalObjectInput(
        map['customTarget'],
        TargetCustomTarget.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deployParameters: pulumi.decodeOptionalInput(
        map['deployParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptionalInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      executionConfigs: pulumi.decodeOptionalInput(
        map['executionConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, TargetExecutionConfig.fromMap),
      ),
      gke: pulumi.decodeOptionalObjectInput(map['gke'], TargetGke.fromMap),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      multiTarget: pulumi.decodeOptionalObjectInput(
        map['multiTarget'],
        TargetMultiTarget.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requireApproval: pulumi.decodeOptionalInput(
        map['requireApproval'],
        pulumi.decodeBool,
      ),
      run: pulumi.decodeOptionalObjectInput(map['run'], TargetRun.fromMap),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
