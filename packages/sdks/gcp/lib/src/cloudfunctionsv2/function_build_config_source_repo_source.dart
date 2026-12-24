// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionBuildConfigSourceRepoSource({
  /// Regex matching branches to build.
  final pulumi.Input<String?>? branchName,

  /// Regex matching tags to build.
  final pulumi.Input<String?>? commitSha,

  /// Directory, relative to the source root, in which to run the build.
  final pulumi.Input<String?>? dir,

  /// Only trigger a build if the revision regex does
  /// NOT match the revision regex.
  final pulumi.Input<bool?>? invertRegex,

  /// ID of the project that owns the Cloud Source Repository. If omitted, the
  /// project ID requesting the build is assumed.
  final pulumi.Input<String?>? projectId,

  /// Name of the Cloud Source Repository.
  final pulumi.Input<String?>? repoName,

  /// Regex matching tags to build.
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
