// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_summary_item_response.dart';

/// Validation status summary for a database.
class const DbLevelValidationStatusResponse({
  /// Name of database.
  final pulumi.Input<String?>? databaseName,

  /// End time of a database level validation.
  final pulumi.Input<String?>? endedOn,

  /// Start time of a database level validation.
  final pulumi.Input<String?>? startedOn,

  /// Summary of database level validations.
  final pulumi.Input<List<ValidationSummaryItemResponse>?>? summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'endedOn': ?endedOn,
      'startedOn': ?startedOn,
      'summary':
          ?pulumi.Input.mapOptionalInputValue<
            List<ValidationSummaryItemResponse>,
            List<Map<String, dynamic>>
          >(
            summary,
            (value) =>
                pulumi.Input.encodeList<
                  ValidationSummaryItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      endedOn: pulumi.decodeOptionalInput(map['endedOn'], pulumi.decodeString),
      startedOn: pulumi.decodeOptionalInput(
        map['startedOn'],
        pulumi.decodeString,
      ),
      summary: pulumi.decodeOptionalInput(
        map['summary'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidationSummaryItemResponse.fromMap,
        ),
      ),
    );
  }
}
