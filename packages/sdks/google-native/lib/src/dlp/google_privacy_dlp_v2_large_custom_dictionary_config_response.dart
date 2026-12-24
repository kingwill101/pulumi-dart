// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_field_response.dart';
import 'google_privacy_dlp_v2_cloud_storage_file_set_response.dart';
import 'google_privacy_dlp_v2_cloud_storage_path_response.dart';

/// Configuration for a custom dictionary created from a data source of any size up to the maximum size defined in the [limits](https://cloud.google.com/dlp/limits) page. The artifacts of dictionary creation are stored in the specified Cloud Storage location. Consider using `CustomInfoType.Dictionary` for smaller dictionaries that satisfy the size requirements.
class const GooglePrivacyDlpV2LargeCustomDictionaryConfigResponse({
  /// Field in a BigQuery table where each cell represents a dictionary phrase.
  required final pulumi.Input<GooglePrivacyDlpV2BigQueryFieldResponse>
  bigQueryField,

  /// Set of files containing newline-delimited lists of dictionary phrases.
  required final pulumi.Input<GooglePrivacyDlpV2CloudStorageFileSetResponse>
  cloudStorageFileSet,

  /// Location to store dictionary artifacts in Cloud Storage. These files will only be accessible by project owners and the DLP API. If any of these artifacts are modified, the dictionary is considered invalid and can no longer be used.
  required final pulumi.Input<GooglePrivacyDlpV2CloudStoragePathResponse>
  outputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryField':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BigQueryFieldResponse,
            Map<String, dynamic>
          >(bigQueryField, (value) => value.toMap()),
      'cloudStorageFileSet':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CloudStorageFileSetResponse,
            Map<String, dynamic>
          >(cloudStorageFileSet, (value) => value.toMap()),
      'outputPath':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2CloudStoragePathResponse,
            Map<String, dynamic>
          >(outputPath, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryField: pulumi.decodeObjectInput(
        map['bigQueryField'],
        GooglePrivacyDlpV2BigQueryFieldResponse.fromMap,
      ),
      cloudStorageFileSet: pulumi.decodeObjectInput(
        map['cloudStorageFileSet'],
        GooglePrivacyDlpV2CloudStorageFileSetResponse.fromMap,
      ),
      outputPath: pulumi.decodeObjectInput(
        map['outputPath'],
        GooglePrivacyDlpV2CloudStoragePathResponse.fromMap,
      ),
    );
  }
}
