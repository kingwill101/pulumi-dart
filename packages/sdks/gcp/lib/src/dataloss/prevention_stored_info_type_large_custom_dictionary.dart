// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_stored_info_type_large_custom_dictionary_big_query_field.dart';
import 'prevention_stored_info_type_large_custom_dictionary_cloud_storage_file_set.dart';
import 'prevention_stored_info_type_large_custom_dictionary_output_path.dart';

class const PreventionStoredInfoTypeLargeCustomDictionary({
  /// Field in a BigQuery table where each cell represents a dictionary phrase.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionStoredInfoTypeLargeCustomDictionaryBigQueryField?
  >?
  bigQueryField,

  /// Set of files containing newline-delimited lists of dictionary phrases.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionStoredInfoTypeLargeCustomDictionaryCloudStorageFileSet?
  >?
  cloudStorageFileSet,

  /// Location to store dictionary artifacts in Google Cloud Storage. These files will only be accessible by project owners and the DLP API.
  /// If any of these artifacts are modified, the dictionary is considered invalid and can no longer be used.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionStoredInfoTypeLargeCustomDictionaryOutputPath
  >
  outputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryField':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionStoredInfoTypeLargeCustomDictionaryBigQueryField,
            Map<String, dynamic>
          >(bigQueryField, (value) => value.toMap()),
      'cloudStorageFileSet':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionStoredInfoTypeLargeCustomDictionaryCloudStorageFileSet,
            Map<String, dynamic>
          >(cloudStorageFileSet, (value) => value.toMap()),
      'outputPath':
          pulumi.Input.mapInputValue<
            PreventionStoredInfoTypeLargeCustomDictionaryOutputPath,
            Map<String, dynamic>
          >(outputPath, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryField: pulumi.decodeOptionalObjectInput(
        map['bigQueryField'],
        PreventionStoredInfoTypeLargeCustomDictionaryBigQueryField.fromMap,
      ),
      cloudStorageFileSet: pulumi.decodeOptionalObjectInput(
        map['cloudStorageFileSet'],
        PreventionStoredInfoTypeLargeCustomDictionaryCloudStorageFileSet
            .fromMap,
      ),
      outputPath: pulumi.decodeObjectInput(
        map['outputPath'],
        PreventionStoredInfoTypeLargeCustomDictionaryOutputPath.fromMap,
      ),
    );
  }
}
