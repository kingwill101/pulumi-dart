// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_context_containeranalysis_v1beta1.dart';

/// A SourceContext referring to a Gerrit project.
class const GerritSourceContextContaineranalysisV1beta1({
  /// An alias, which may be a branch or tag.
  final pulumi.Input<AliasContextContaineranalysisV1beta1?>? aliasContext,

  /// The full project name within the host. Projects may be nested, so "project/subproject" is a valid project name. The "repo name" is the hostURI/project.
  final pulumi.Input<String?>? gerritProject,

  /// The URI of a running Gerrit instance.
  final pulumi.Input<String?>? hostUri,

  /// A revision (commit) ID.
  final pulumi.Input<String?>? revisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasContext':
          ?pulumi.Input.mapOptionalInputValue<
            AliasContextContaineranalysisV1beta1,
            Map<String, dynamic>
          >(aliasContext, (value) => value.toMap()),
      'gerritProject': ?gerritProject,
      'hostUri': ?hostUri,
      'revisionId': ?revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasContext: pulumi.decodeOptionalObjectInput(
        map['aliasContext'],
        AliasContextContaineranalysisV1beta1.fromMap,
      ),
      gerritProject: pulumi.decodeOptionalInput(
        map['gerritProject'],
        pulumi.decodeString,
      ),
      hostUri: pulumi.decodeOptionalInput(map['hostUri'], pulumi.decodeString),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
