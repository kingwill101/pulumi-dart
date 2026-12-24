// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectArtifacts({
  /// Artifact identifier. Must be the same specified inside the AWS CodeBuild build
  /// specification.
  final pulumi.Input<String?>? artifactIdentifier,

  /// Specifies the bucket owner's access for objects that another account uploads to
  /// their Amazon S3 bucket. By default, only the account that uploads the objects to the bucket has access to these
  /// objects. This property allows you to give the bucket owner access to these objects. Valid values are `NONE`,
  /// `READ_ONLY`, and `FULL`. your CodeBuild service role must have the `s3:PutBucketAcl` permission. This permission
  /// allows CodeBuild to modify the access control list for the bucket.
  final pulumi.Input<String?>? bucketOwnerAccess,

  /// Whether to disable encrypting output artifacts. If `type` is set to `NO_ARTIFACTS`,
  /// this value is ignored. Defaults to `false`.
  final pulumi.Input<bool?>? encryptionDisabled,

  /// Information about the build output artifact location. If `type` is set to `CODEPIPELINE` or
  /// `NO_ARTIFACTS`, this value is ignored. If `type` is set to `S3`, this is the name of the output bucket.
  final pulumi.Input<String?>? location,

  /// Name of the project. If `type` is set to `S3`, this is the name of the output artifact object
  final pulumi.Input<String?>? name,

  /// Namespace to use in storing build artifacts. If `type` is set to `S3`, then valid values
  /// are `BUILD_ID`, `NONE`.
  final pulumi.Input<String?>? namespaceType,

  /// Whether a name specified in the build specification overrides the artifact name.
  final pulumi.Input<bool?>? overrideArtifactName,

  /// Type of build output artifact to create. If `type` is set to `S3`, valid values are `NONE`,
  /// `ZIP`
  final pulumi.Input<String?>? packaging,

  /// If `type` is set to `S3`, this is the path to the output artifact.
  final pulumi.Input<String?>? path,

  /// Build output artifact's type. Valid values: `CODEPIPELINE`, `NO_ARTIFACTS`, `S3`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactIdentifier': ?artifactIdentifier,
      'bucketOwnerAccess': ?bucketOwnerAccess,
      'encryptionDisabled': ?encryptionDisabled,
      'location': ?location,
      'name': ?name,
      'namespaceType': ?namespaceType,
      'overrideArtifactName': ?overrideArtifactName,
      'packaging': ?packaging,
      'path': ?path,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactIdentifier: pulumi.decodeOptionalInput(
        map['artifactIdentifier'],
        pulumi.decodeString,
      ),
      bucketOwnerAccess: pulumi.decodeOptionalInput(
        map['bucketOwnerAccess'],
        pulumi.decodeString,
      ),
      encryptionDisabled: pulumi.decodeOptionalInput(
        map['encryptionDisabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceType: pulumi.decodeOptionalInput(
        map['namespaceType'],
        pulumi.decodeString,
      ),
      overrideArtifactName: pulumi.decodeOptionalInput(
        map['overrideArtifactName'],
        pulumi.decodeBool,
      ),
      packaging: pulumi.decodeOptionalInput(
        map['packaging'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
