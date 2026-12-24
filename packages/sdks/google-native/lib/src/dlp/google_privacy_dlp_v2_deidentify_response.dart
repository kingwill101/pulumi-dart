// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_transformation_config_response.dart';
import 'google_privacy_dlp_v2_transformation_details_storage_config_response.dart';

/// Create a de-identified copy of the requested table or files. A TransformationDetail will be created for each transformation. If any rows in BigQuery are skipped during de-identification (transformation errors or row size exceeds BigQuery insert API limits) they are placed in the failure output table. If the original row exceeds the BigQuery insert API limit it will be truncated when written to the failure output table. The failure output table can be set in the action.deidentify.output.big_query_output.deidentified_failure_output_table field, if no table is set, a table will be automatically created in the same project and dataset as the original table. Compatible with: Inspect
class const GooglePrivacyDlpV2DeidentifyResponse({
  /// User settable Cloud Storage bucket and folders to store de-identified files. This field must be set for cloud storage deidentification. The output Cloud Storage bucket must be different from the input bucket. De-identified files will overwrite files in the output path. Form of: gs://bucket/folder/ or gs://bucket
  required final pulumi.Input<String> cloudStorageOutput,

  /// List of user-specified file type groups to transform. If specified, only the files with these filetypes will be transformed. If empty, all supported files will be transformed. Supported types may be automatically added over time. If a file type is set in this field that isn't supported by the Deidentify action then the job will fail and will not be successfully created/started. Currently the only filetypes supported are: IMAGES, TEXT_FILES, CSV, TSV.
  required final pulumi.Input<List<String>> fileTypesToTransform,

  /// User specified deidentify templates and configs for structured, unstructured, and image files.
  required final pulumi.Input<GooglePrivacyDlpV2TransformationConfigResponse>
  transformationConfig,

  /// Config for storing transformation details. This is separate from the de-identified content, and contains metadata about the successful transformations and/or failures that occurred while de-identifying. This needs to be set in order for users to access information about the status of each transformation (see TransformationDetails message for more information about what is noted).
  required final pulumi.Input<
    GooglePrivacyDlpV2TransformationDetailsStorageConfigResponse
  >
  transformationDetailsStorageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStorageOutput': cloudStorageOutput,
      'fileTypesToTransform': fileTypesToTransform,
      'transformationConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2TransformationConfigResponse,
            Map<String, dynamic>
          >(transformationConfig, (value) => value.toMap()),
      'transformationDetailsStorageConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2TransformationDetailsStorageConfigResponse,
            Map<String, dynamic>
          >(transformationDetailsStorageConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudStorageOutput: pulumi.decodeInput(
        map['cloudStorageOutput'],
        pulumi.decodeString,
      ),
      fileTypesToTransform: pulumi.decodeInput(
        map['fileTypesToTransform'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transformationConfig: pulumi.decodeObjectInput(
        map['transformationConfig'],
        GooglePrivacyDlpV2TransformationConfigResponse.fromMap,
      ),
      transformationDetailsStorageConfig: pulumi.decodeObjectInput(
        map['transformationDetailsStorageConfig'],
        GooglePrivacyDlpV2TransformationDetailsStorageConfigResponse.fromMap,
      ),
    );
  }
}
