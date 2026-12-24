// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_repo_id_response_containeranalysis_v1beta1.dart';

/// A unique identifier for a Cloud Repo.
class const RepoIdResponseContaineranalysisV1beta1({
  /// A combination of a project ID and a repo name.
  required final pulumi.Input<ProjectRepoIdResponseContaineranalysisV1beta1>
  projectRepoId,

  /// A server-assigned, globally unique identifier.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectRepoId':
          pulumi.Input.mapInputValue<
            ProjectRepoIdResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(projectRepoId, (value) => value.toMap()),
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectRepoId: pulumi.decodeObjectInput(
        map['projectRepoId'],
        ProjectRepoIdResponseContaineranalysisV1beta1.fromMap,
      ),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
