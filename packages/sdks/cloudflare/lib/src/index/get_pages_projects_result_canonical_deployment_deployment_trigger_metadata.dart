// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultCanonicalDeploymentDeploymentTriggerMetadata({
  /// Where the trigger happened.
  required final pulumi.Input<String> branch,

  /// Whether the deployment trigger commit was dirty.
  required final pulumi.Input<bool> commitDirty,

  /// Hash of the deployment trigger commit.
  required final pulumi.Input<String> commitHash,

  /// Message of the deployment trigger commit.
  required final pulumi.Input<String> commitMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': branch,
      'commitDirty': commitDirty,
      'commitHash': commitHash,
      'commitMessage': commitMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeInput(map['branch'], pulumi.decodeString),
      commitDirty: pulumi.decodeInput(map['commitDirty'], pulumi.decodeBool),
      commitHash: pulumi.decodeInput(map['commitHash'], pulumi.decodeString),
      commitMessage: pulumi.decodeInput(
        map['commitMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
