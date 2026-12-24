// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_artifact_response.dart';
import 'delivery_pipeline_response.dart';
import 'release_condition_response.dart';
import 'target_response.dart';

/// Result data returned by getRelease.
class const GetReleaseResult({
  /// Indicates whether this is an abandoned release.
  final bool? abandoned,

  /// User annotations. These attributes can only be set and used by the user, and not by Cloud Deploy. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  final Map<String, String>? annotations,

  /// List of artifacts to pass through to Skaffold command.
  final List<BuildArtifactResponse>? buildArtifacts,

  /// Information around the state of the Release.
  final ReleaseConditionResponse? condition,

  /// Time at which the `Release` was created.
  final String? createTime,

  /// Snapshot of the parent pipeline taken at release creation time.
  final DeliveryPipelineResponse? deliveryPipelineSnapshot,

  /// Optional. The deploy parameters to use for all targets in this release.
  final Map<String, String>? deployParameters,

  /// Description of the `Release`. Max length is 255 characters.
  final String? description,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Labels are attributes that can be set and used by both the user and by Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  final Map<String, String>? labels,

  /// Optional. Name of the `Release`. Format is `projects/{project}/locations/{location}/deliveryPipelines/{deliveryPipeline}/releases/a-z{0,62}`.
  final String? name,

  /// Time at which the render completed.
  final String? renderEndTime,

  /// Time at which the render began.
  final String? renderStartTime,

  /// Current state of the render operation.
  final String? renderState,

  /// Filepath of the Skaffold config inside of the config URI.
  final String? skaffoldConfigPath,

  /// Cloud Storage URI of tar.gz archive containing Skaffold configuration.
  final String? skaffoldConfigUri,

  /// The Skaffold version to use when operating on this release, such as "1.20.0". Not all versions are valid; Cloud Deploy supports a specific set of versions. If unset, the most recent supported Skaffold version will be used.
  final String? skaffoldVersion,

  /// Map from target ID to the target artifacts created during the render operation.
  final Map<String, String>? targetArtifacts,

  /// Map from target ID to details of the render operation for that target.
  final Map<String, String>? targetRenders,

  /// Snapshot of the targets taken at release creation time.
  final List<TargetResponse>? targetSnapshots,

  /// Unique identifier of the `Release`.
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abandoned': ?abandoned,
      'annotations': ?annotations,
      'buildArtifacts': ?switch (buildArtifacts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<BuildArtifactResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'condition': ?condition?.toMap(),
      'createTime': ?createTime,
      'deliveryPipelineSnapshot': ?deliveryPipelineSnapshot?.toMap(),
      'deployParameters': ?deployParameters,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'renderEndTime': ?renderEndTime,
      'renderStartTime': ?renderStartTime,
      'renderState': ?renderState,
      'skaffoldConfigPath': ?skaffoldConfigPath,
      'skaffoldConfigUri': ?skaffoldConfigUri,
      'skaffoldVersion': ?skaffoldVersion,
      'targetArtifacts': ?targetArtifacts,
      'targetRenders': ?targetRenders,
      'targetSnapshots': ?switch (targetSnapshots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TargetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abandoned: pulumi.decodeOptional(map['abandoned'], pulumi.decodeBool),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      buildArtifacts: pulumi.decodeOptional(
        map['buildArtifacts'],
        (value) =>
            pulumi.decodeObjectList(value, BuildArtifactResponse.fromMap),
      ),
      condition: pulumi.decodeNullableObject(
        map['condition'],
        ReleaseConditionResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deliveryPipelineSnapshot: pulumi.decodeNullableObject(
        map['deliveryPipelineSnapshot'],
        DeliveryPipelineResponse.fromMap,
      ),
      deployParameters: pulumi.decodeOptional(
        map['deployParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      renderEndTime: pulumi.decodeOptional(
        map['renderEndTime'],
        pulumi.decodeString,
      ),
      renderStartTime: pulumi.decodeOptional(
        map['renderStartTime'],
        pulumi.decodeString,
      ),
      renderState: pulumi.decodeOptional(
        map['renderState'],
        pulumi.decodeString,
      ),
      skaffoldConfigPath: pulumi.decodeOptional(
        map['skaffoldConfigPath'],
        pulumi.decodeString,
      ),
      skaffoldConfigUri: pulumi.decodeOptional(
        map['skaffoldConfigUri'],
        pulumi.decodeString,
      ),
      skaffoldVersion: pulumi.decodeOptional(
        map['skaffoldVersion'],
        pulumi.decodeString,
      ),
      targetArtifacts: pulumi.decodeOptional(
        map['targetArtifacts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRenders: pulumi.decodeOptional(
        map['targetRenders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetSnapshots: pulumi.decodeOptional(
        map['targetSnapshots'],
        (value) => pulumi.decodeObjectList(value, TargetResponse.fromMap),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
