// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_substate_details_response.dart';

/// State of migration.
class const MigrationStatusResponse({
  /// Current migration sub state details.
  required final pulumi.Input<MigrationSubstateDetailsResponse>
  currentSubStateDetails,

  /// Error message, if any, for the migration state.
  required final pulumi.Input<String> error,

  /// State of migration.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentSubStateDetails':
          pulumi.Input.mapInputValue<
            MigrationSubstateDetailsResponse,
            Map<String, dynamic>
          >(currentSubStateDetails, (value) => value.toMap()),
      'error': error,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentSubStateDetails: pulumi.decodeObjectInput(
        map['currentSubStateDetails'],
        MigrationSubstateDetailsResponse.fromMap,
      ),
      error: pulumi.decodeInput(map['error'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
