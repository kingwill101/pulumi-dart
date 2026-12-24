// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Location of the source in a Google Cloud Source Repository.
class const RepoSourceCloudfunctionsV2alpha({
  /// Regex matching branches to build. The syntax of the regular expressions accepted is the syntax accepted by RE2 and described at https://github.com/google/re2/wiki/Syntax
  final pulumi.Input<String?>? branchName,

  /// Explicit commit SHA to build.
  final pulumi.Input<String?>? commitSha,

  /// Directory, relative to the source root, in which to run the build. This must be a relative path. If a step's `dir` is specified and is an absolute path, this value is ignored for that step's execution. eg. helloworld (no leading slash allowed)
  final pulumi.Input<String?>? dir,

  /// ID of the project that owns the Cloud Source Repository. If omitted, the project ID requesting the build is assumed.
  final pulumi.Input<String?>? project,

  /// Name of the Cloud Source Repository.
  final pulumi.Input<String?>? repoName,

  /// Regex matching tags to build. The syntax of the regular expressions accepted is the syntax accepted by RE2 and described at https://github.com/google/re2/wiki/Syntax
  final pulumi.Input<String?>? tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': ?branchName,
      'commitSha': ?commitSha,
      'dir': ?dir,
      'project': ?project,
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
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repoName: pulumi.decodeOptionalInput(
        map['repoName'],
        pulumi.decodeString,
      ),
      tagName: pulumi.decodeOptionalInput(map['tagName'], pulumi.decodeString),
    );
  }
}
