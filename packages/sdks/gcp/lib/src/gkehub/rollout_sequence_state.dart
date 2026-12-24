// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rollout_sequence_auto_upgrade_config.dart';
import 'rollout_sequence_ignored_clusters_selector.dart';
import 'rollout_sequence_operational_state.dart';
import 'rollout_sequence_stage.dart';

/// Input properties used for looking up and filtering RolloutSequence resources.
class const RolloutSequenceState({
  /// Configuration for automatic upgrades.
  /// If not specified, the system applies default behavior.
  /// Structure is documented below.
  final pulumi.Input<RolloutSequenceAutoUpgradeConfig?>? autoUpgradeConfig,

  /// The timestamp at which the Rollout Sequence was created.
  final pulumi.Input<String?>? createTime,

  /// The timestamp at the Rollout Sequence was deleted.
  final pulumi.Input<String?>? deleteTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Human readable display name of the Rollout Sequence.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// etag of the Rollout Sequence.
  final pulumi.Input<String?>? etag,

  /// Selector for clusters to exclude from the Rollout Sequence.
  /// Structure is documented below.
  final pulumi.Input<RolloutSequenceIgnoredClustersSelector?>?
  ignoredClustersSelector,

  /// Labels for this Rollout Sequence.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Minimum control plane version that the clusters in the sequence should be upgraded to.
  /// Setting this field will cause the creation of a rollout to the specified version.
  /// Any rollout of the same type already running on the first stage of the sequence will be cancelled to allow for the creation of the new rollout.
  /// Should be a valid [semantic version](https://semver.org/).
  /// Version aliases are supported, as described in the [cluster version docs](https://docs.cloud.google.com/kubernetes-engine/versioning#specifying_cluster_version).
  /// Note that the `latest` and `-` aliases are not supported for this field.
  /// Supported formats: `1.X`, `1.X.Y`, `1.X.Y-gke.N`.
  final pulumi.Input<String?>? minControlPlaneVersion,

  /// Minimum node version that the clusters in the sequence should be upgraded to.
  /// Setting this field will cause the creation of a rollout to the specified version.
  /// Any rollout of the same type already running on the first stage of the sequence will be cancelled to allow for the creation of the new rollout.
  /// Should be a valid [semantic version](https://semver.org/).
  /// Version aliases are supported, as described in the [cluster version docs](https://docs.cloud.google.com/kubernetes-engine/versioning#specifying_cluster_version).
  /// Note that the `latest` and `-` aliases are not supported for this field.
  /// Supported formats: `1.X`, `1.X.Y`, `1.X.Y-gke.N`.
  final pulumi.Input<String?>? minNodeVersion,

  /// The full resource name of the RolloutSequence.
  final pulumi.Input<String?>? name,

  /// The operational state of the rollout sequence.
  /// Structure is documented below.
  final pulumi.Input<List<RolloutSequenceOperationalState>?>? operationalStates,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The user-provided identifier of the RolloutSequence.
  final pulumi.Input<String?>? rolloutSequenceId,

  /// Ordered list of stages that constitute this Rollout Sequence.
  /// Structure is documented below.
  final pulumi.Input<List<RolloutSequenceStage>?>? stages,

  /// The current target control plane version.
  final pulumi.Input<String?>? targetControlPlaneVersion,

  /// The current target node version.
  final pulumi.Input<String?>? targetNodeVersion,

  /// Google-generated UUID for this resource.
  final pulumi.Input<String?>? uid,

  /// The timestamp at which the Rollout Sequence was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RolloutSequenceAutoUpgradeConfig,
            Map<String, dynamic>
          >(autoUpgradeConfig, (value) => value.toMap()),
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'ignoredClustersSelector':
          ?pulumi.Input.mapOptionalInputValue<
            RolloutSequenceIgnoredClustersSelector,
            Map<String, dynamic>
          >(ignoredClustersSelector, (value) => value.toMap()),
      'labels': ?labels,
      'minControlPlaneVersion': ?minControlPlaneVersion,
      'minNodeVersion': ?minNodeVersion,
      'name': ?name,
      'operationalStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<RolloutSequenceOperationalState>,
            List<Map<String, dynamic>>
          >(
            operationalStates,
            (value) =>
                pulumi.Input.encodeList<
                  RolloutSequenceOperationalState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'rolloutSequenceId': ?rolloutSequenceId,
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<RolloutSequenceStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  RolloutSequenceStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetControlPlaneVersion': ?targetControlPlaneVersion,
      'targetNodeVersion': ?targetNodeVersion,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeConfig: pulumi.decodeOptionalObjectInput(
        map['autoUpgradeConfig'],
        RolloutSequenceAutoUpgradeConfig.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      ignoredClustersSelector: pulumi.decodeOptionalObjectInput(
        map['ignoredClustersSelector'],
        RolloutSequenceIgnoredClustersSelector.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      minControlPlaneVersion: pulumi.decodeOptionalInput(
        map['minControlPlaneVersion'],
        pulumi.decodeString,
      ),
      minNodeVersion: pulumi.decodeOptionalInput(
        map['minNodeVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operationalStates: pulumi.decodeOptionalInput(
        map['operationalStates'],
        (value) => pulumi.decodeObjectList(
          value,
          RolloutSequenceOperationalState.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rolloutSequenceId: pulumi.decodeOptionalInput(
        map['rolloutSequenceId'],
        pulumi.decodeString,
      ),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, RolloutSequenceStage.fromMap),
      ),
      targetControlPlaneVersion: pulumi.decodeOptionalInput(
        map['targetControlPlaneVersion'],
        pulumi.decodeString,
      ),
      targetNodeVersion: pulumi.decodeOptionalInput(
        map['targetNodeVersion'],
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
