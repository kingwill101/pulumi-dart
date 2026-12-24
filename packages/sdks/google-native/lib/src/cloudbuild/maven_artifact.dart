// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Maven artifact to upload to Artifact Registry upon successful completion of all build steps.
class const MavenArtifact({
  /// Maven `artifactId` value used when uploading the artifact to Artifact Registry.
  final pulumi.Input<String?>? artifactId,

  /// Maven `groupId` value used when uploading the artifact to Artifact Registry.
  final pulumi.Input<String?>? groupId,

  /// Path to an artifact in the build's workspace to be uploaded to Artifact Registry. This can be either an absolute path, e.g. /workspace/my-app/target/my-app-1.0.SNAPSHOT.jar or a relative path from /workspace, e.g. my-app/target/my-app-1.0.SNAPSHOT.jar.
  final pulumi.Input<String?>? path,

  /// Artifact Registry repository, in the form "https://$REGION-maven.pkg.dev/$PROJECT/$REPOSITORY" Artifact in the workspace specified by path will be uploaded to Artifact Registry with this location as a prefix.
  final pulumi.Input<String?>? repository,

  /// Maven `version` value used when uploading the artifact to Artifact Registry.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactId': ?artifactId,
      'groupId': ?groupId,
      'path': ?path,
      'repository': ?repository,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactId: pulumi.decodeOptionalInput(
        map['artifactId'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
