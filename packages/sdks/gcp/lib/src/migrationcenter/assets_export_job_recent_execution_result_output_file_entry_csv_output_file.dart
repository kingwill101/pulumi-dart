// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_recent_execution_result_output_file_entry_csv_output_file_signed_uri.dart';

class const AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFile({
  /// (Output)
  /// Number of columns in the file.
  final pulumi.Input<int?>? columnsCount,

  /// (Output)
  /// Number of rows in the file.
  final pulumi.Input<int?>? rowCount,

  /// (Output)
  /// Contains a signed URI.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFileSignedUri
    >?
  >?
  signedUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnsCount': ?columnsCount,
      'rowCount': ?rowCount,
      'signedUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFileSignedUri
            >,
            List<Map<String, dynamic>>
          >(
            signedUris,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFileSignedUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnsCount: pulumi.decodeOptionalInput(
        map['columnsCount'],
        pulumi.decodeInt,
      ),
      rowCount: pulumi.decodeOptionalInput(map['rowCount'], pulumi.decodeInt),
      signedUris: pulumi.decodeOptionalInput(
        map['signedUris'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFileSignedUri
              .fromMap,
        ),
      ),
    );
  }
}
