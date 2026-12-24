// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Location of the source in a Google Cloud Source Repository.
class const RepoSourceResponse({
  /// Regex matching branches to build. The syntax of the regular expressions accepted is the syntax accepted by RE2 and described at https://github.com/google/re2/wiki/Syntax
  required final pulumi.Input<String> branchName,

  /// Explicit commit SHA to build.
  required final pulumi.Input<String> commitSha,

  /// Directory, relative to the source root, in which to run the build. This must be a relative path. If a step's `dir` is specified and is an absolute path, this value is ignored for that step's execution.
  required final pulumi.Input<String> dir,

  /// Only trigger a build if the revision regex does NOT match the revision regex.
  required final pulumi.Input<bool> invertRegex,

  /// ID of the project that owns the Cloud Source Repository. If omitted, the project ID requesting the build is assumed.
  required final pulumi.Input<String> project,

  /// Name of the Cloud Source Repository.
  required final pulumi.Input<String> repoName,

  /// Substitutions to use in a triggered build. Should only be used with RunBuildTrigger
  required final pulumi.Input<Map<String, String>> substitutions,

  /// Regex matching tags to build. The syntax of the regular expressions accepted is the syntax accepted by RE2 and described at https://github.com/google/re2/wiki/Syntax
  required final pulumi.Input<String> tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': branchName,
      'commitSha': commitSha,
      'dir': dir,
      'invertRegex': invertRegex,
      'project': project,
      'repoName': repoName,
      'substitutions': substitutions,
      'tagName': tagName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      commitSha: pulumi.decodeInput(map['commitSha'], pulumi.decodeString),
      dir: pulumi.decodeInput(map['dir'], pulumi.decodeString),
      invertRegex: pulumi.decodeInput(map['invertRegex'], pulumi.decodeBool),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      repoName: pulumi.decodeInput(map['repoName'], pulumi.decodeString),
      substitutions: pulumi.decodeInput(
        map['substitutions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagName: pulumi.decodeInput(map['tagName'], pulumi.decodeString),
    );
  }
}
