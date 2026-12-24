// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_storage_config_cloud_storage_options_file_set.dart';

class const PreventionJobTriggerInspectJobStorageConfigCloudStorageOptions({
  /// Max number of bytes to scan from a file. If a scanned file's size is bigger than this value
  /// then the rest of the bytes are omitted.
  final pulumi.Input<int?>? bytesLimitPerFile,

  /// Max percentage of bytes to scan from a file. The rest are omitted. The number of bytes scanned is rounded down.
  /// Must be between 0 and 100, inclusively. Both 0 and 100 means no limit.
  final pulumi.Input<int?>? bytesLimitPerFilePercent,

  /// Set of files to scan.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSet
  >
  fileSet,

  /// List of file type groups to include in the scan. If empty, all files are scanned and available data
  /// format processors are applied. In addition, the binary content of the selected files is always scanned as well.
  /// Images are scanned only as binary if the specified region does not support image inspection and no fileTypes were specified.
  /// Each value may be one of: `BINARY_FILE`, `TEXT_FILE`, `IMAGE`, `WORD`, `PDF`, `AVRO`, `CSV`, `TSV`, `POWERPOINT`, `EXCEL`.
  final pulumi.Input<List<String>?>? fileTypes,

  /// Limits the number of files to scan to this percentage of the input FileSet. Number of files scanned is rounded down.
  /// Must be between 0 and 100, inclusively. Both 0 and 100 means no limit.
  final pulumi.Input<int?>? filesLimitPercent,

  /// How to sample bytes if not all bytes are scanned. Meaningful only when used in conjunction with bytesLimitPerFile.
  /// If not specified, scanning would start from the top.
  /// Possible values are: `TOP`, `RANDOM_START`.
  final pulumi.Input<String?>? sampleMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytesLimitPerFile': ?bytesLimitPerFile,
      'bytesLimitPerFilePercent': ?bytesLimitPerFilePercent,
      'fileSet':
          pulumi.Input.mapInputValue<
            PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSet,
            Map<String, dynamic>
          >(fileSet, (value) => value.toMap()),
      'fileTypes': ?fileTypes,
      'filesLimitPercent': ?filesLimitPercent,
      'sampleMethod': ?sampleMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytesLimitPerFile: pulumi.decodeOptionalInput(
        map['bytesLimitPerFile'],
        pulumi.decodeInt,
      ),
      bytesLimitPerFilePercent: pulumi.decodeOptionalInput(
        map['bytesLimitPerFilePercent'],
        pulumi.decodeInt,
      ),
      fileSet: pulumi.decodeObjectInput(
        map['fileSet'],
        PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSet
            .fromMap,
      ),
      fileTypes: pulumi.decodeOptionalInput(
        map['fileTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filesLimitPercent: pulumi.decodeOptionalInput(
        map['filesLimitPercent'],
        pulumi.decodeInt,
      ),
      sampleMethod: pulumi.decodeOptionalInput(
        map['sampleMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
