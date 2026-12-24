// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTriggerTriggerTemplate({
  /// Name of the branch to build. Exactly one a of branch name, tag, or commit SHA must be provided.
  /// This field is a regular expression.
  required final pulumi.Input<String> branchName,

  /// Explicit commit SHA to build. Exactly one of a branch name, tag, or commit SHA must be provided.
  required final pulumi.Input<String> commitSha,

  /// Directory, relative to the source root, in which to run the build.
  ///
  /// This must be a relative path. If a step's dir is specified and
  /// is an absolute path, this value is ignored for that step's
  /// execution.
  required final pulumi.Input<String> dir,

  /// Only trigger a build if the revision regex does NOT match the revision regex.
  required final pulumi.Input<bool> invertRegex,

  /// ID of the project that owns the Cloud Source Repository. If
  /// omitted, the project ID requesting the build is assumed.
  required final pulumi.Input<String> projectId,

  /// Name of the Cloud Source Repository. If omitted, the name "default" is assumed.
  required final pulumi.Input<String> repoName,

  /// Name of the tag to build. Exactly one of a branch name, tag, or commit SHA must be provided.
  /// This field is a regular expression.
  required final pulumi.Input<String> tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': branchName,
      'commitSha': commitSha,
      'dir': dir,
      'invertRegex': invertRegex,
      'projectId': projectId,
      'repoName': repoName,
      'tagName': tagName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      commitSha: pulumi.decodeInput(map['commitSha'], pulumi.decodeString),
      dir: pulumi.decodeInput(map['dir'], pulumi.decodeString),
      invertRegex: pulumi.decodeInput(map['invertRegex'], pulumi.decodeBool),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      repoName: pulumi.decodeInput(map['repoName'], pulumi.decodeString),
      tagName: pulumi.decodeInput(map['tagName'], pulumi.decodeString),
    );
  }
}
