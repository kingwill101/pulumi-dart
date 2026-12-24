// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Build information of the Instance if it's in `ACTIVE` state.
class const BuildResponse({
  /// Commit ID of the latest commit in the build.
  required final pulumi.Input<String> commitId,

  /// Commit time of the latest commit in the build.
  required final pulumi.Input<String> commitTime,

  /// Path of the open source repository: github.com/apigee/registry.
  required final pulumi.Input<String> repo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitId': commitId,
      'commitTime': commitTime,
      'repo': repo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitId: pulumi.decodeInput(map['commitId'], pulumi.decodeString),
      commitTime: pulumi.decodeInput(map['commitTime'], pulumi.decodeString),
      repo: pulumi.decodeInput(map['repo'], pulumi.decodeString),
    );
  }
}
