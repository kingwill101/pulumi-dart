// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_access_review_history_definition_by_id_args_doc}
/// Arguments for getAccessReviewHistoryDefinitionById.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_access_review_history_definition_by_id_args_doc}
class const GetAccessReviewHistoryDefinitionByIdArgs({
  /// The id of the access review history definition.
  required final pulumi.Input<String> historyDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'historyDefinitionId': historyDefinitionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      historyDefinitionId: pulumi.decodeInput(
        map['historyDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
