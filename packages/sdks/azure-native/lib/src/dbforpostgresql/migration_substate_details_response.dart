// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_migration_state_response.dart';
import 'validation_details_response.dart';

/// Details of migration substate.
class const MigrationSubstateDetailsResponse({
  /// Substate of migration.
  required final pulumi.Input<String> currentSubState,
  final pulumi.Input<Map<String, DatabaseMigrationStateResponse>?>? dbDetails,

  /// Details for the validation for migration.
  final pulumi.Input<ValidationDetailsResponse?>? validationDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentSubState': currentSubState,
      'dbDetails':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DatabaseMigrationStateResponse>,
            Map<String, Map<String, dynamic>>
          >(
            dbDetails,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DatabaseMigrationStateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationDetailsResponse,
            Map<String, dynamic>
          >(validationDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentSubState: pulumi.decodeInput(
        map['currentSubState'],
        pulumi.decodeString,
      ),
      dbDetails: pulumi.decodeOptionalInput(
        map['dbDetails'],
        (value) => pulumi.decodeObjectMap(
          value,
          DatabaseMigrationStateResponse.fromMap,
        ),
      ),
      validationDetails: pulumi.decodeOptionalObjectInput(
        map['validationDetails'],
        ValidationDetailsResponse.fromMap,
      ),
    );
  }
}
