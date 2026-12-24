// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_recent_execution_result_output_file_entry.dart';

class const AssetsExportJobRecentExecutionResultOutputFile({
  /// (Output)
  /// List of output files.
  /// Structure is documented below.
  final pulumi.Input<
    List<AssetsExportJobRecentExecutionResultOutputFileEntry>?
  >?
  entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetsExportJobRecentExecutionResultOutputFileEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultOutputFileEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultOutputFileEntry.fromMap,
        ),
      ),
    );
  }
}
