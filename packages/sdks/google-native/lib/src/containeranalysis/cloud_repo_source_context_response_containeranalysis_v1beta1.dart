// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_context_response_containeranalysis_v1beta1.dart';
import 'repo_id_response_containeranalysis_v1beta1.dart';

/// A CloudRepoSourceContext denotes a particular revision in a Google Cloud Source Repo.
class const CloudRepoSourceContextResponseContaineranalysisV1beta1({
  /// An alias, which may be a branch or tag.
  required final pulumi.Input<AliasContextResponseContaineranalysisV1beta1>
  aliasContext,

  /// The ID of the repo.
  required final pulumi.Input<RepoIdResponseContaineranalysisV1beta1> repoId,

  /// A revision ID.
  required final pulumi.Input<String> revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasContext':
          pulumi.Input.mapInputValue<
            AliasContextResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(aliasContext, (value) => value.toMap()),
      'repoId':
          pulumi.Input.mapInputValue<
            RepoIdResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(repoId, (value) => value.toMap()),
      'revisionId': revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasContext: pulumi.decodeObjectInput(
        map['aliasContext'],
        AliasContextResponseContaineranalysisV1beta1.fromMap,
      ),
      repoId: pulumi.decodeObjectInput(
        map['repoId'],
        RepoIdResponseContaineranalysisV1beta1.fromMap,
      ),
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
    );
  }
}
