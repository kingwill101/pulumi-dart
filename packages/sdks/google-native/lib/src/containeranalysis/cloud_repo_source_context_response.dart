// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_context_response.dart';
import 'repo_id_response.dart';

/// A CloudRepoSourceContext denotes a particular revision in a Google Cloud Source Repo.
class const CloudRepoSourceContextResponse({
  /// An alias, which may be a branch or tag.
  required final pulumi.Input<AliasContextResponse> aliasContext,

  /// The ID of the repo.
  required final pulumi.Input<RepoIdResponse> repoId,

  /// A revision ID.
  required final pulumi.Input<String> revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasContext':
          pulumi.Input.mapInputValue<
            AliasContextResponse,
            Map<String, dynamic>
          >(aliasContext, (value) => value.toMap()),
      'repoId':
          pulumi.Input.mapInputValue<RepoIdResponse, Map<String, dynamic>>(
            repoId,
            (value) => value.toMap(),
          ),
      'revisionId': revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasContext: pulumi.decodeObjectInput(
        map['aliasContext'],
        AliasContextResponse.fromMap,
      ),
      repoId: pulumi.decodeObjectInput(map['repoId'], RepoIdResponse.fromMap),
      revisionId: pulumi.decodeInput(map['revisionId'], pulumi.decodeString),
    );
  }
}
