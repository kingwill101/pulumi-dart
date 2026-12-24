// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_scope_access_review_history_definition_by_id_args_doc}
/// Arguments for getScopeAccessReviewHistoryDefinitionById.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_scope_access_review_history_definition_by_id_args_doc}
class const GetScopeAccessReviewHistoryDefinitionByIdArgs({
  /// The id of the access review history definition.
  required final pulumi.Input<String> historyDefinitionId,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'historyDefinitionId': historyDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      historyDefinitionId: pulumi.decodeInput(
        map['historyDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
