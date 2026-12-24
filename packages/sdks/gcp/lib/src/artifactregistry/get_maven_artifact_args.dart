// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_get_maven_artifact_get_maven_artifact_args_doc}
/// Arguments for getMavenArtifact.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_get_maven_artifact_get_maven_artifact_args_doc}
class const GetMavenArtifactArgs({
  /// The name of the artifact to fetch. Can optionally include a specific version (e.g., `my_artifact:1.2.3`). If no version is provided, the latest version is used.
  required final pulumi.Input<String> artifactId,

  /// Group ID for the artifact. Example: `com.google.guava`
  required final pulumi.Input<String> groupId,

  /// The location of the Artifact Registry repository.
  required final pulumi.Input<String> location,

  /// The ID of the project that owns the repository. If not provided, the provider-level project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the repository containing the Maven artifact.
  required final pulumi.Input<String> repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': artifactId,
      'groupId': groupId,
      'location': location,
      'project': ?project,
      'repositoryId': repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
