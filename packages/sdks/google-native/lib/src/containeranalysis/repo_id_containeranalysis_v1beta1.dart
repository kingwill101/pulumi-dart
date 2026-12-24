// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_repo_id_containeranalysis_v1beta1.dart';

/// A unique identifier for a Cloud Repo.
class const RepoIdContaineranalysisV1beta1({
  /// A combination of a project ID and a repo name.
  final pulumi.Input<ProjectRepoIdContaineranalysisV1beta1?>? projectRepoId,

  /// A server-assigned, globally unique identifier.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectRepoId':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectRepoIdContaineranalysisV1beta1,
            Map<String, dynamic>
          >(projectRepoId, (value) => value.toMap()),
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectRepoId: pulumi.decodeOptionalObjectInput(
        map['projectRepoId'],
        ProjectRepoIdContaineranalysisV1beta1.fromMap,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
