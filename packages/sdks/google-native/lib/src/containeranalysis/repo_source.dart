// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RepoSource describes the location of the source in a Google Cloud Source Repository.
class const RepoSource({
  /// Name of the branch to build.
  final pulumi.Input<String?>? branchName,

  /// Explicit commit SHA to build.
  final pulumi.Input<String?>? commitSha,

  /// ID of the project that owns the repo.
  final pulumi.Input<String?>? project,

  /// Name of the repo.
  final pulumi.Input<String?>? repoName,

  /// Name of the tag to build.
  final pulumi.Input<String?>? tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': ?branchName,
      'commitSha': ?commitSha,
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
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repoName: pulumi.decodeOptionalInput(
        map['repoName'],
        pulumi.decodeString,
      ),
      tagName: pulumi.decodeOptionalInput(map['tagName'], pulumi.decodeString),
    );
  }
}
