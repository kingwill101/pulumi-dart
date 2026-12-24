// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'copy_progress_details_response.dart';

/// Detailed status of current Sql Db migration.
class const SqlDbMigrationStatusDetailsResponse({
  /// Details on progress of ADF copy activities.
  required final pulumi.Input<List<CopyProgressDetailsResponse>>
  listOfCopyProgressDetails,

  /// Current State of Migration.
  required final pulumi.Input<String> migrationState,

  /// Sql Data Copy errors, if any.
  required final pulumi.Input<List<String>> sqlDataCopyErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listOfCopyProgressDetails':
          pulumi.Input.mapInputValue<
            List<CopyProgressDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            listOfCopyProgressDetails,
            (value) =>
                pulumi.Input.encodeList<
                  CopyProgressDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'migrationState': migrationState,
      'sqlDataCopyErrors': sqlDataCopyErrors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listOfCopyProgressDetails: pulumi.decodeInput(
        map['listOfCopyProgressDetails'],
        (value) =>
            pulumi.decodeObjectList(value, CopyProgressDetailsResponse.fromMap),
      ),
      migrationState: pulumi.decodeInput(
        map['migrationState'],
        pulumi.decodeString,
      ),
      sqlDataCopyErrors: pulumi.decodeInput(
        map['sqlDataCopyErrors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
