// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMavenArtifactsMavenArtifact({
  /// The name of the artifact to fetch.
  required final pulumi.Input<String> artifactId,

  /// The time the artifact was created.
  required final pulumi.Input<String> createTime,

  /// Group ID for the artifact.
  required final pulumi.Input<String> groupId,

  /// The fully qualified name of the fetched artifact. Format:
  /// ```
  /// projects/{{project}}/locations/{{location}}/repositories/{{repository_id}}/mavenArtifacts/{{group_id}}:{{artifact_id}}:{{version}}
  /// ```
  required final pulumi.Input<String> name,

  /// URL to access the pom file of the artifact.
  required final pulumi.Input<String> pomUri,

  /// The time the artifact was last updated.
  required final pulumi.Input<String> updateTime,

  /// The version of the Maven artifact.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': artifactId,
      'createTime': createTime,
      'groupId': groupId,
      'name': name,
      'pomUri': pomUri,
      'updateTime': updateTime,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pomUri: pulumi.decodeInput(map['pomUri'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
