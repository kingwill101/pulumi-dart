// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_maven_artifacts_maven_artifact.dart';

/// Result data returned by getMavenArtifacts.
class const GetMavenArtifactsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// A list of all retrieved Artifact Registry Maven artifacts. Structure is defined below.
  final List<GetMavenArtifactsMavenArtifact>? mavenArtifacts,
  final String? project,
  final String? repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'mavenArtifacts': ?switch (mavenArtifacts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMavenArtifactsMavenArtifact,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'repositoryId': ?repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mavenArtifacts: pulumi.decodeOptional(
        map['mavenArtifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMavenArtifactsMavenArtifact.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
