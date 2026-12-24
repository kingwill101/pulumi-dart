// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_context.dart';
import 'repo_id.dart';

/// A CloudRepoSourceContext denotes a particular revision in a Google Cloud Source Repo.
class const CloudRepoSourceContext({
  /// An alias, which may be a branch or tag.
  final pulumi.Input<AliasContext?>? aliasContext,

  /// The ID of the repo.
  final pulumi.Input<RepoId?>? repoId,

  /// A revision ID.
  final pulumi.Input<String?>? revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasContext':
          ?pulumi.Input.mapOptionalInputValue<
            AliasContext,
            Map<String, dynamic>
          >(aliasContext, (value) => value.toMap()),
      'repoId':
          ?pulumi.Input.mapOptionalInputValue<RepoId, Map<String, dynamic>>(
            repoId,
            (value) => value.toMap(),
          ),
      'revisionId': ?revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasContext: pulumi.decodeOptionalObjectInput(
        map['aliasContext'],
        AliasContext.fromMap,
      ),
      repoId: pulumi.decodeOptionalObjectInput(map['repoId'], RepoId.fromMap),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
