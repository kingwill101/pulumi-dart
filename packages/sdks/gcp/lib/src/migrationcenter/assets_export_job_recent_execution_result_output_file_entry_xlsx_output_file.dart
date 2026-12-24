// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_recent_execution_result_output_file_entry_xlsx_output_file_signed_uri.dart';

class const AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFile({
  /// (Output)
  /// Contains a signed URI.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFileSignedUri
    >?
  >?
  signedUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signedUris':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFileSignedUri
            >,
            List<Map<String, dynamic>>
          >(
            signedUris,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFileSignedUri,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signedUris: pulumi.decodeOptionalInput(
        map['signedUris'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFileSignedUri
              .fromMap,
        ),
      ),
    );
  }
}
