// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_cloud_storage_options_file_types_item.dart';
import 'google_privacy_dlp_v2_cloud_storage_options_sample_method.dart';
import 'google_privacy_dlp_v2_file_set.dart';

/// Options defining a file or a set of files within a Cloud Storage bucket.
class const GooglePrivacyDlpV2CloudStorageOptions({
  /// Max number of bytes to scan from a file. If a scanned file's size is bigger than this value then the rest of the bytes are omitted. Only one of `bytes_limit_per_file` and `bytes_limit_per_file_percent` can be specified. This field can't be set if de-identification is requested. For certain file types, setting this field has no effect. For more information, see [Limits on bytes scanned per file](https://cloud.google.com/dlp/docs/supported-file-types#max-byte-size-per-file).
  final pulumi.Input<String?>? bytesLimitPerFile,

  /// Max percentage of bytes to scan from a file. The rest are omitted. The number of bytes scanned is rounded down. Must be between 0 and 100, inclusively. Both 0 and 100 means no limit. Defaults to 0. Only one of bytes_limit_per_file and bytes_limit_per_file_percent can be specified. This field can't be set if de-identification is requested. For certain file types, setting this field has no effect. For more information, see [Limits on bytes scanned per file](https://cloud.google.com/dlp/docs/supported-file-types#max-byte-size-per-file).
  final pulumi.Input<int?>? bytesLimitPerFilePercent,

  /// The set of one or more files to scan.
  final pulumi.Input<GooglePrivacyDlpV2FileSet?>? fileSet,

  /// List of file type groups to include in the scan. If empty, all files are scanned and available data format processors are applied. In addition, the binary content of the selected files is always scanned as well. Images are scanned only as binary if the specified region does not support image inspection and no file_types were specified. Image inspection is restricted to 'global', 'us', 'asia', and 'europe'.
  final pulumi.Input<List<GooglePrivacyDlpV2CloudStorageOptionsFileTypesItem>?>?
  fileTypes,

  /// Limits the number of files to scan to this percentage of the input FileSet. Number of files scanned is rounded down. Must be between 0 and 100, inclusively. Both 0 and 100 means no limit. Defaults to 0.
  final pulumi.Input<int?>? filesLimitPercent,
  final pulumi.Input<GooglePrivacyDlpV2CloudStorageOptionsSampleMethod?>?
  sampleMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytesLimitPerFile': ?bytesLimitPerFile,
      'bytesLimitPerFilePercent': ?bytesLimitPerFilePercent,
      'fileSet':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2FileSet,
            Map<String, dynamic>
          >(fileSet, (value) => value.toMap()),
      'fileTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2CloudStorageOptionsFileTypesItem>,
            List<String>
          >(
            fileTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2CloudStorageOptionsFileTypesItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'filesLimitPercent': ?filesLimitPercent,
      'sampleMethod':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2CloudStorageOptionsSampleMethod,
            String
          >(sampleMethod, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytesLimitPerFile: pulumi.decodeOptionalInput(
        map['bytesLimitPerFile'],
        pulumi.decodeString,
      ),
      bytesLimitPerFilePercent: pulumi.decodeOptionalInput(
        map['bytesLimitPerFilePercent'],
        pulumi.decodeInt,
      ),
      fileSet: pulumi.decodeOptionalObjectInput(
        map['fileSet'],
        GooglePrivacyDlpV2FileSet.fromMap,
      ),
      fileTypes: pulumi.decodeOptionalInput(
        map['fileTypes'],
        (value) => pulumi.decodeEnumList(
          value,
          GooglePrivacyDlpV2CloudStorageOptionsFileTypesItem.fromValue,
        ),
      ),
      filesLimitPercent: pulumi.decodeOptionalInput(
        map['filesLimitPercent'],
        pulumi.decodeInt,
      ),
      sampleMethod: pulumi.decodeEnumOptionalInput(
        map['sampleMethod'],
        GooglePrivacyDlpV2CloudStorageOptionsSampleMethod.fromValue,
      ),
    );
  }
}
