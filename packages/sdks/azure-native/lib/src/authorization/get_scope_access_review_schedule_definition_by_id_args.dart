// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_scope_access_review_schedule_definition_by_id_args_doc}
/// Arguments for getScopeAccessReviewScheduleDefinitionById.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_scope_access_review_schedule_definition_by_id_args_doc}
class const GetScopeAccessReviewScheduleDefinitionByIdArgs({
  /// The id of the access review schedule definition.
  required final pulumi.Input<String> scheduleDefinitionId,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduleDefinitionId': scheduleDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleDefinitionId: pulumi.decodeInput(
        map['scheduleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
