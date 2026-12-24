// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_job_mapping_pipeline_job_fhir_streaming_source.dart';
import 'pipeline_job_mapping_pipeline_job_mapping_config.dart';

class const PipelineJobMappingPipelineJob({
  /// If set, the mapping pipeline will write snapshots to this
  /// FHIR store without assigning stable IDs. You must
  /// grant your pipeline project's Cloud Healthcare Service
  /// Agent serviceaccount healthcare.fhirResources.executeBundle
  /// and healthcare.fhirResources.create permissions on the
  /// destination store. The destination store must set
  /// [disableReferentialIntegrity][FhirStore.disable_referential_integrity]
  /// to true. The destination store must use FHIR version R4.
  /// Format: project/{projectID}/locations/{locationID}/datasets/{datasetName}/fhirStores/{fhirStoreID}.
  final pulumi.Input<String?>? fhirStoreDestination,

  /// A streaming FHIR data source.
  /// Structure is documented below.
  final pulumi.Input<PipelineJobMappingPipelineJobFhirStreamingSource?>?
  fhirStreamingSource,

  /// The location of the mapping configuration.
  /// Structure is documented below.
  required final pulumi.Input<PipelineJobMappingPipelineJobMappingConfig>
  mappingConfig,

  /// If set to true, a mapping pipeline will send output snapshots
  /// to the reconciliation pipeline in its dataset. A reconciliation
  /// pipeline must exist in this dataset before a mapping pipeline
  /// with a reconciliation destination can be created.
  final pulumi.Input<bool?>? reconciliationDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fhirStoreDestination': ?fhirStoreDestination,
      'fhirStreamingSource':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobMappingPipelineJobFhirStreamingSource,
            Map<String, dynamic>
          >(fhirStreamingSource, (value) => value.toMap()),
      'mappingConfig':
          pulumi.Input.mapInputValue<
            PipelineJobMappingPipelineJobMappingConfig,
            Map<String, dynamic>
          >(mappingConfig, (value) => value.toMap()),
      'reconciliationDestination': ?reconciliationDestination,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirStoreDestination: pulumi.decodeOptionalInput(
        map['fhirStoreDestination'],
        pulumi.decodeString,
      ),
      fhirStreamingSource: pulumi.decodeOptionalObjectInput(
        map['fhirStreamingSource'],
        PipelineJobMappingPipelineJobFhirStreamingSource.fromMap,
      ),
      mappingConfig: pulumi.decodeObjectInput(
        map['mappingConfig'],
        PipelineJobMappingPipelineJobMappingConfig.fromMap,
      ),
      reconciliationDestination: pulumi.decodeOptionalInput(
        map['reconciliationDestination'],
        pulumi.decodeBool,
      ),
    );
  }
}
