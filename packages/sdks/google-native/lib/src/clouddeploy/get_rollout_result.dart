// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_response.dart';
import 'phase_response.dart';

/// Result data returned by getRollout.
class const GetRolloutResult({
  /// User annotations. These attributes can only be set and used by the user, and not by Cloud Deploy. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  final Map<String, String>? annotations,

  /// Approval state of the `Rollout`.
  final String? approvalState,

  /// Time at which the `Rollout` was approved.
  final String? approveTime,

  /// Name of the `ControllerRollout`. Format is `projects/{project}/locations/{location}/deliveryPipelines/{deliveryPipeline}/releases/{release}/rollouts/a-z{0,62}`.
  final String? controllerRollout,

  /// Time at which the `Rollout` was created.
  final String? createTime,

  /// Time at which the `Rollout` finished deploying.
  final String? deployEndTime,

  /// The reason this rollout failed. This will always be unspecified while the rollout is in progress.
  final String? deployFailureCause,

  /// Time at which the `Rollout` started deploying.
  final String? deployStartTime,

  /// The resource name of the Cloud Build `Build` object that is used to deploy the Rollout. Format is `projects/{project}/locations/{location}/builds/{build}`.
  final String? deployingBuild,

  /// Description of the `Rollout` for user purposes. Max length is 255 characters.
  final String? description,

  /// Time at which the `Rollout` was enqueued.
  final String? enqueueTime,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Additional information about the rollout failure, if available.
  final String? failureReason,

  /// Labels are attributes that can be set and used by both the user and by Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  final Map<String, String>? labels,

  /// Metadata contains information about the rollout.
  final MetadataResponse? metadata,

  /// Optional. Name of the `Rollout`. Format is `projects/{project}/locations/{location}/deliveryPipelines/{deliveryPipeline}/releases/{release}/rollouts/a-z{0,62}`.
  final String? name,

  /// The phases that represent the workflows of this `Rollout`.
  final List<PhaseResponse>? phases,

  /// Name of the `Rollout` that is rolled back by this `Rollout`. Empty if this `Rollout` wasn't created as a rollback.
  final String? rollbackOfRollout,

  /// Names of `Rollouts` that rolled back this `Rollout`.
  final List<String>? rolledBackByRollouts,

  /// Current state of the `Rollout`.
  final String? state,

  /// The ID of Target to which this `Rollout` is deploying.
  final String? targetId,

  /// Unique identifier of the `Rollout`.
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'approvalState': ?approvalState,
      'approveTime': ?approveTime,
      'controllerRollout': ?controllerRollout,
      'createTime': ?createTime,
      'deployEndTime': ?deployEndTime,
      'deployFailureCause': ?deployFailureCause,
      'deployStartTime': ?deployStartTime,
      'deployingBuild': ?deployingBuild,
      'description': ?description,
      'enqueueTime': ?enqueueTime,
      'etag': ?etag,
      'failureReason': ?failureReason,
      'labels': ?labels,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'phases': ?switch (phases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PhaseResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'rollbackOfRollout': ?rollbackOfRollout,
      'rolledBackByRollouts': ?rolledBackByRollouts,
      'state': ?state,
      'targetId': ?targetId,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      approvalState: pulumi.decodeOptional(
        map['approvalState'],
        pulumi.decodeString,
      ),
      approveTime: pulumi.decodeOptional(
        map['approveTime'],
        pulumi.decodeString,
      ),
      controllerRollout: pulumi.decodeOptional(
        map['controllerRollout'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deployEndTime: pulumi.decodeOptional(
        map['deployEndTime'],
        pulumi.decodeString,
      ),
      deployFailureCause: pulumi.decodeOptional(
        map['deployFailureCause'],
        pulumi.decodeString,
      ),
      deployStartTime: pulumi.decodeOptional(
        map['deployStartTime'],
        pulumi.decodeString,
      ),
      deployingBuild: pulumi.decodeOptional(
        map['deployingBuild'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enqueueTime: pulumi.decodeOptional(
        map['enqueueTime'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        MetadataResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      phases: pulumi.decodeOptional(
        map['phases'],
        (value) => pulumi.decodeObjectList(value, PhaseResponse.fromMap),
      ),
      rollbackOfRollout: pulumi.decodeOptional(
        map['rollbackOfRollout'],
        pulumi.decodeString,
      ),
      rolledBackByRollouts: pulumi.decodeOptional(
        map['rolledBackByRollouts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      targetId: pulumi.decodeOptional(map['targetId'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
