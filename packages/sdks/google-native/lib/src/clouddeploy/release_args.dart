// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_artifact.dart';

/// {@template pulumi_clouddeploy_v1_release_args_doc}
/// The set of arguments for Release.
/// {@endtemplate}
/// {@macro pulumi_clouddeploy_v1_release_args_doc}
class const ReleaseArgs({
  /// User annotations. These attributes can only be set and used by the user, and not by Cloud Deploy. See https://google.aip.dev/128#annotations for more details such as format and size limitations.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// List of artifacts to pass through to Skaffold command.
  final pulumi.Input<List<BuildArtifact>?>? buildArtifacts,
  required final pulumi.Input<String> deliveryPipelineId,

  /// Optional. The deploy parameters to use for all targets in this release.
  final pulumi.Input<Map<String, String>?>? deployParameters,

  /// Description of the `Release`. Max length is 255 characters.
  final pulumi.Input<String?>? description,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Labels are attributes that can be set and used by both the user and by Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. Name of the `Release`. Format is `projects/{project}/locations/{location}/deliveryPipelines/{deliveryPipeline}/releases/a-z{0,62}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Required. ID of the `Release`.
  required final pulumi.Input<String> releaseId,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Filepath of the Skaffold config inside of the config URI.
  final pulumi.Input<String?>? skaffoldConfigPath,

  /// Cloud Storage URI of tar.gz archive containing Skaffold configuration.
  final pulumi.Input<String?>? skaffoldConfigUri,

  /// The Skaffold version to use when operating on this release, such as "1.20.0". Not all versions are valid; Cloud Deploy supports a specific set of versions. If unset, the most recent supported Skaffold version will be used.
  final pulumi.Input<String?>? skaffoldVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'buildArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<BuildArtifact>,
            List<Map<String, dynamic>>
          >(
            buildArtifacts,
            (value) =>
                pulumi.Input.encodeList<BuildArtifact, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'deliveryPipelineId': deliveryPipelineId,
      'deployParameters': ?deployParameters,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'releaseId': releaseId,
      'requestId': ?requestId,
      'skaffoldConfigPath': ?skaffoldConfigPath,
      'skaffoldConfigUri': ?skaffoldConfigUri,
      'skaffoldVersion': ?skaffoldVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      buildArtifacts: pulumi.decodeOptionalInput(
        map['buildArtifacts'],
        (value) => pulumi.decodeObjectList(value, BuildArtifact.fromMap),
      ),
      deliveryPipelineId: pulumi.decodeInput(
        map['deliveryPipelineId'],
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
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseId: pulumi.decodeInput(map['releaseId'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      skaffoldConfigPath: pulumi.decodeOptionalInput(
        map['skaffoldConfigPath'],
        pulumi.decodeString,
      ),
      skaffoldConfigUri: pulumi.decodeOptionalInput(
        map['skaffoldConfigUri'],
        pulumi.decodeString,
      ),
      skaffoldVersion: pulumi.decodeOptionalInput(
        map['skaffoldVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
