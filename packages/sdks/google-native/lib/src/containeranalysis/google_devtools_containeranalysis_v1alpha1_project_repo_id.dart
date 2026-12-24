// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Selects a repo using a Google Cloud Platform project ID (e.g., winged-cargo-31) and a repo name within that project.
class const GoogleDevtoolsContaineranalysisV1alpha1ProjectRepoId({
  /// The ID of the project.
  final pulumi.Input<String?>? project,

  /// The name of the repo. Leave empty for the default repo.
  final pulumi.Input<String?>? repoName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'repoName': ?repoName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repoName: pulumi.decodeOptionalInput(
        map['repoName'],
        pulumi.decodeString,
      ),
    );
  }
}
