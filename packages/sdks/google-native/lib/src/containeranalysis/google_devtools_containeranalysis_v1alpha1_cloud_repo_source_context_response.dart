// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_alias_context_response.dart';
import 'google_devtools_containeranalysis_v1alpha1_repo_id_response.dart';

/// A CloudRepoSourceContext denotes a particular revision in a Google Cloud Source Repo.
class const GoogleDevtoolsContaineranalysisV1alpha1CloudRepoSourceContextResponse({
  /// An alias, which may be a branch or tag.
  required final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1AliasContextResponse
  >
  aliasContext,

  /// The ID of the repo.
  required final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1RepoIdResponse
  >
  repoId,

  /// A revision ID.
  required final pulumi.Input<String> revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasContext':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1AliasContextResponse,
            Map<String, dynamic>
          >(aliasContext, (value) => value.toMap()),
      'repoId':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1RepoIdResponse,
            Map<String, dynamic>
          >(repoId, (value) => value.toMap()),
      'revisionId': revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasContext: pulumi.decodeObjectInput(
        map['aliasContext'],
        GoogleDevtoolsContaineranalysisV1alpha1AliasContextResponse.fromMap,
      ),
      repoId: pulumi.decodeObjectInput(
        map['repoId'],
        GoogleDevtoolsContaineranalysisV1alpha1RepoIdResponse.fromMap,
      ),
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
    );
  }
}
