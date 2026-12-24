// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerTriggerTemplate({
  /// Name of the branch to build. Exactly one a of branch name, tag, or commit SHA must be provided.
  /// This field is a regular expression.
  final pulumi.Input<String?>? branchName,

  /// Explicit commit SHA to build. Exactly one of a branch name, tag, or commit SHA must be provided.
  final pulumi.Input<String?>? commitSha,

  /// Directory, relative to the source root, in which to run the build.
  /// This must be a relative path. If a step's dir is specified and
  /// is an absolute path, this value is ignored for that step's
  /// execution.
  final pulumi.Input<String?>? dir,

  /// Only trigger a build if the revision regex does NOT match the revision regex.
  final pulumi.Input<bool?>? invertRegex,

  /// ID of the project that owns the Cloud Source Repository. If
  /// omitted, the project ID requesting the build is assumed.
  final pulumi.Input<String?>? projectId,

  /// Name of the Cloud Source Repository. If omitted, the name "default" is assumed.
  final pulumi.Input<String?>? repoName,

  /// Name of the tag to build. Exactly one of a branch name, tag, or commit SHA must be provided.
  /// This field is a regular expression.
  final pulumi.Input<String?>? tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': ?branchName,
      'commitSha': ?commitSha,
      'dir': ?dir,
      'invertRegex': ?invertRegex,
      'projectId': ?projectId,
      'repoName': ?repoName,
      'tagName': ?tagName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeOptionalInput(
        map['branchName'],
        pulumi.decodeString,
      ),
      commitSha: pulumi.decodeOptionalInput(
        map['commitSha'],
        pulumi.decodeString,
      ),
      dir: pulumi.decodeOptionalInput(map['dir'], pulumi.decodeString),
      invertRegex: pulumi.decodeOptionalInput(
        map['invertRegex'],
        pulumi.decodeBool,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      repoName: pulumi.decodeOptionalInput(
        map['repoName'],
        pulumi.decodeString,
      ),
      tagName: pulumi.decodeOptionalInput(map['tagName'], pulumi.decodeString),
    );
  }
}
