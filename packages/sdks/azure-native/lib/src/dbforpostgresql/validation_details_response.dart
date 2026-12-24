// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_level_validation_status_response.dart';
import 'validation_summary_item_response.dart';

/// Details for the validation for migration.
class const ValidationDetailsResponse({
  /// Details of server level validations.
  final pulumi.Input<List<DbLevelValidationStatusResponse>?>?
  dbLevelValidationDetails,

  /// Details of server level validations.
  final pulumi.Input<List<ValidationSummaryItemResponse>?>?
  serverLevelValidationDetails,

  /// Validation status for migration.
  final pulumi.Input<String?>? status,

  /// End time (UTC) for validation.
  final pulumi.Input<String?>? validationEndTimeInUtc,

  /// Start time (UTC) for validation.
  final pulumi.Input<String?>? validationStartTimeInUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbLevelValidationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<DbLevelValidationStatusResponse>,
            List<Map<String, dynamic>>
          >(
            dbLevelValidationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DbLevelValidationStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverLevelValidationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ValidationSummaryItemResponse>,
            List<Map<String, dynamic>>
          >(
            serverLevelValidationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ValidationSummaryItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'validationEndTimeInUtc': ?validationEndTimeInUtc,
      'validationStartTimeInUtc': ?validationStartTimeInUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbLevelValidationDetails: pulumi.decodeOptionalInput(
        map['dbLevelValidationDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          DbLevelValidationStatusResponse.fromMap,
        ),
      ),
      serverLevelValidationDetails: pulumi.decodeOptionalInput(
        map['serverLevelValidationDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidationSummaryItemResponse.fromMap,
        ),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      validationEndTimeInUtc: pulumi.decodeOptionalInput(
        map['validationEndTimeInUtc'],
        pulumi.decodeString,
      ),
      validationStartTimeInUtc: pulumi.decodeOptionalInput(
        map['validationStartTimeInUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
