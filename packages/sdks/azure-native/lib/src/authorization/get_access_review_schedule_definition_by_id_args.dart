// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_access_review_schedule_definition_by_id_args_doc}
/// Arguments for getAccessReviewScheduleDefinitionById.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_access_review_schedule_definition_by_id_args_doc}
class const GetAccessReviewScheduleDefinitionByIdArgs({
  /// The id of the access review schedule definition.
  required final pulumi.Input<String> scheduleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scheduleDefinitionId': scheduleDefinitionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleDefinitionId: pulumi.decodeInput(
        map['scheduleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
