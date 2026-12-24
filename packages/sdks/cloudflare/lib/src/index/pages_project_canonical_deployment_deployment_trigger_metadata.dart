// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesProjectCanonicalDeploymentDeploymentTriggerMetadata({
  /// Where the trigger happened.
  final pulumi.Input<String?>? branch,

  /// Whether the deployment trigger commit was dirty.
  final pulumi.Input<bool?>? commitDirty,

  /// Hash of the deployment trigger commit.
  final pulumi.Input<String?>? commitHash,

  /// Message of the deployment trigger commit.
  final pulumi.Input<String?>? commitMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'commitDirty': ?commitDirty,
      'commitHash': ?commitHash,
      'commitMessage': ?commitMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      commitDirty: pulumi.decodeOptionalInput(
        map['commitDirty'],
        pulumi.decodeBool,
      ),
      commitHash: pulumi.decodeOptionalInput(
        map['commitHash'],
        pulumi.decodeString,
      ),
      commitMessage: pulumi.decodeOptionalInput(
        map['commitMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
