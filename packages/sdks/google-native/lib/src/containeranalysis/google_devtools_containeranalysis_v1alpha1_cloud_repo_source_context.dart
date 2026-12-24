// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_alias_context.dart';
import 'google_devtools_containeranalysis_v1alpha1_repo_id.dart';

/// A CloudRepoSourceContext denotes a particular revision in a Google Cloud Source Repo.
class const GoogleDevtoolsContaineranalysisV1alpha1CloudRepoSourceContext({
  /// An alias, which may be a branch or tag.
  final pulumi.Input<GoogleDevtoolsContaineranalysisV1alpha1AliasContext?>?
  aliasContext,

  /// The ID of the repo.
  final pulumi.Input<GoogleDevtoolsContaineranalysisV1alpha1RepoId?>? repoId,

  /// A revision ID.
  final pulumi.Input<String?>? revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasContext':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1AliasContext,
            Map<String, dynamic>
          >(aliasContext, (value) => value.toMap()),
      'repoId':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1RepoId,
            Map<String, dynamic>
          >(repoId, (value) => value.toMap()),
      'revisionId': ?revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasContext: pulumi.decodeOptionalObjectInput(
        map['aliasContext'],
        GoogleDevtoolsContaineranalysisV1alpha1AliasContext.fromMap,
      ),
      repoId: pulumi.decodeOptionalObjectInput(
        map['repoId'],
        GoogleDevtoolsContaineranalysisV1alpha1RepoId.fromMap,
      ),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
