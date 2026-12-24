// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_recent_execution_result_output_file_entry_csv_output_file.dart';
import 'assets_export_job_recent_execution_result_output_file_entry_xlsx_output_file.dart';

class const AssetsExportJobRecentExecutionResultOutputFileEntry({
  /// (Output)
  /// Contains a single output file of type CSV.
  /// Structure is documented below.
  final pulumi.Input<
    List<AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFile>?
  >?
  csvOutputFiles,

  /// (Output)
  /// File size in bytes.
  final pulumi.Input<String?>? fileSizeBytes,

  /// (Output)
  /// Contains a single output file of type XLSX.
  /// Structure is documented below.
  final pulumi.Input<
    List<AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFile>?
  >?
  xlsxOutputFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csvOutputFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFile
            >,
            List<Map<String, dynamic>>
          >(
            csvOutputFiles,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSizeBytes': ?fileSizeBytes,
      'xlsxOutputFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFile
            >,
            List<Map<String, dynamic>>
          >(
            xlsxOutputFiles,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csvOutputFiles: pulumi.decodeOptionalInput(
        map['csvOutputFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultOutputFileEntryCsvOutputFile
              .fromMap,
        ),
      ),
      fileSizeBytes: pulumi.decodeOptionalInput(
        map['fileSizeBytes'],
        pulumi.decodeString,
      ),
      xlsxOutputFiles: pulumi.decodeOptionalInput(
        map['xlsxOutputFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFile
              .fromMap,
        ),
      ),
    );
  }
}
