// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMavenArtifact.
class const GetMavenArtifactResult({
  final String? artifactId,

  /// The time the artifact was created.
  final String? createTime,
  final String? groupId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The fully qualified name of the fetched artifact. Format:
  /// ```
  /// projects/{{project}}/locations/{{location}}/repositories/{{repository_id}}/mavenArtifacts/{{group_id}}:{{artifact_id}}:{{version}}
  /// ```
  final String? name,

  /// URL to access the pom file of the artifact. Example: `us-west4-maven.pkg.dev/test-project/test-repo/com/google/guava/guava/31.0/guava-31.0.pom`
  final String? pomUri,
  final String? project,
  final String? repositoryId,

  /// The time the artifact was last updated.
  final String? updateTime,

  /// The version of the Maven artifact.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': ?artifactId,
      'createTime': ?createTime,
      'groupId': ?groupId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'pomUri': ?pomUri,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'updateTime': ?updateTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeOptional(map['artifactId'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pomUri: pulumi.decodeOptional(map['pomUri'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
