// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_action_deidentify_transformation_config.dart';
import 'prevention_job_trigger_inspect_job_action_deidentify_transformation_details_storage_config.dart';

class const PreventionJobTriggerInspectJobActionDeidentify({
  /// User settable Cloud Storage bucket and folders to store de-identified files.
  /// This field must be set for cloud storage deidentification.
  /// The output Cloud Storage bucket must be different from the input bucket.
  /// De-identified files will overwrite files in the output path.
  /// Form of: gs://bucket/folder/ or gs://bucket
  required final pulumi.Input<String> cloudStorageOutput,

  /// List of user-specified file type groups to transform. If specified, only the files with these filetypes will be transformed.
  /// If empty, all supported files will be transformed. Supported types may be automatically added over time.
  /// If a file type is set in this field that isn't supported by the Deidentify action then the job will fail and will not be successfully created/started.
  /// Each value may be one of: `IMAGE`, `TEXT_FILE`, `CSV`, `TSV`.
  final pulumi.Input<List<String>?>? fileTypesToTransforms,

  /// User specified deidentify templates and configs for structured, unstructured, and image files.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobActionDeidentifyTransformationConfig?
  >?
  transformationConfig,

  /// Config for storing transformation details.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobActionDeidentifyTransformationDetailsStorageConfig?
  >?
  transformationDetailsStorageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStorageOutput': cloudStorageOutput,
      'fileTypesToTransforms': ?fileTypesToTransforms,
      'transformationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobActionDeidentifyTransformationConfig,
            Map<String, dynamic>
          >(transformationConfig, (value) => value.toMap()),
      'transformationDetailsStorageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobActionDeidentifyTransformationDetailsStorageConfig,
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
      fileTypesToTransforms: pulumi.decodeOptionalInput(
        map['fileTypesToTransforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transformationConfig: pulumi.decodeOptionalObjectInput(
        map['transformationConfig'],
        PreventionJobTriggerInspectJobActionDeidentifyTransformationConfig
            .fromMap,
      ),
      transformationDetailsStorageConfig: pulumi.decodeOptionalObjectInput(
        map['transformationDetailsStorageConfig'],
        PreventionJobTriggerInspectJobActionDeidentifyTransformationDetailsStorageConfig
            .fromMap,
      ),
    );
  }
}
