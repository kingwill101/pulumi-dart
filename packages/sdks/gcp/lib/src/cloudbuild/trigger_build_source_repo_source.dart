// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerBuildSourceRepoSource({
  /// Regex matching branches to build. Exactly one a of branch name, tag, or commit SHA must be provided.
  /// The syntax of the regular expressions accepted is the syntax accepted by RE2 and
  /// described at https://github.com/google/re2/wiki/Syntax
  final pulumi.Input<String?>? branchName,

  /// Explicit commit SHA to build. Exactly one a of branch name, tag, or commit SHA must be provided.
  final pulumi.Input<String?>? commitSha,

  /// Directory, relative to the source root, in which to run the build.
  /// This must be a relative path. If a step's dir is specified and is an absolute path,
  /// this value is ignored for that step's execution.
  final pulumi.Input<String?>? dir,

  /// Only trigger a build if the revision regex does NOT match the revision regex.
  final pulumi.Input<bool?>? invertRegex,

  /// ID of the project that owns the Cloud Source Repository.
  /// If omitted, the project ID requesting the build is assumed.
  final pulumi.Input<String?>? projectId,

  /// Name of the Cloud Source Repository.
  required final pulumi.Input<String> repoName,

  /// Substitutions to use in a triggered build. Should only be used with triggers.run
  final pulumi.Input<Map<String, String>?>? substitutions,

  /// Regex matching tags to build. Exactly one a of branch name, tag, or commit SHA must be provided.
  /// The syntax of the regular expressions accepted is the syntax accepted by RE2 and
  /// described at https://github.com/google/re2/wiki/Syntax
  final pulumi.Input<String?>? tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': ?branchName,
      'commitSha': ?commitSha,
      'dir': ?dir,
      'invertRegex': ?invertRegex,
      'projectId': ?projectId,
      'repoName': repoName,
      'substitutions': ?substitutions,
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
      repoName: pulumi.decodeInput(map['repoName'], pulumi.decodeString),
      substitutions: pulumi.decodeOptionalInput(
        map['substitutions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagName: pulumi.decodeOptionalInput(map['tagName'], pulumi.decodeString),
    );
  }
}
