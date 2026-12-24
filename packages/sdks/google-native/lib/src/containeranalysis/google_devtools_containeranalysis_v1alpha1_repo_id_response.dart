// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_project_repo_id_response.dart';

/// A unique identifier for a Cloud Repo.
class const GoogleDevtoolsContaineranalysisV1alpha1RepoIdResponse({
  /// A combination of a project ID and a repo name.
  required final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1ProjectRepoIdResponse
  >
  projectRepoId,

  /// A server-assigned, globally unique identifier.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectRepoId':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1ProjectRepoIdResponse,
            Map<String, dynamic>
          >(projectRepoId, (value) => value.toMap()),
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectRepoId: pulumi.decodeObjectInput(
        map['projectRepoId'],
        GoogleDevtoolsContaineranalysisV1alpha1ProjectRepoIdResponse.fromMap,
      ),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
