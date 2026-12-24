// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_job_reconciliation_pipeline_job_merge_config.dart';

class const PipelineJobReconciliationPipelineJob({
  /// The harmonized FHIR store to write harmonized FHIR resources to,
  /// in the format of: project/{projectID}/locations/{locationID}/datasets/{datasetName}/fhirStores/{id}
  final pulumi.Input<String?>? fhirStoreDestination,

  /// Specifies the top level directory of the matching configs used
  /// in all mapping pipelines, which extract properties for resources
  /// to be matched on.
  /// Example: gs://{bucket-id}/{path/to/matching/configs}
  required final pulumi.Input<String> matchingUriPrefix,

  /// Specifies the location of the reconciliation configuration.
  /// Structure is documented below.
  required final pulumi.Input<PipelineJobReconciliationPipelineJobMergeConfig>
  mergeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fhirStoreDestination': ?fhirStoreDestination,
      'matchingUriPrefix': matchingUriPrefix,
      'mergeConfig':
          pulumi.Input.mapInputValue<
            PipelineJobReconciliationPipelineJobMergeConfig,
            Map<String, dynamic>
          >(mergeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirStoreDestination: pulumi.decodeOptionalInput(
        map['fhirStoreDestination'],
        pulumi.decodeString,
      ),
      matchingUriPrefix: pulumi.decodeInput(
        map['matchingUriPrefix'],
        pulumi.decodeString,
      ),
      mergeConfig: pulumi.decodeObjectInput(
        map['mergeConfig'],
        PipelineJobReconciliationPipelineJobMergeConfig.fromMap,
      ),
    );
  }
}
