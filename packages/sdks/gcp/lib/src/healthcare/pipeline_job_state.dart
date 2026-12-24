// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_job_backfill_pipeline_job.dart';
import 'pipeline_job_mapping_pipeline_job.dart';
import 'pipeline_job_reconciliation_pipeline_job.dart';

/// Input properties used for looking up and filtering PipelineJob resources.
class const PipelineJobState({
  /// Specifies the backfill configuration.
  /// Structure is documented below.
  final pulumi.Input<PipelineJobBackfillPipelineJob?>? backfillPipelineJob,

  /// Healthcare Dataset under which the Pipeline Job is to run
  final pulumi.Input<String?>? dataset,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// If true, disables writing lineage for the pipeline.
  final pulumi.Input<bool?>? disableLineage,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// User-supplied key-value pairs used to organize Pipeline Jobs.
  /// Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of
  /// maximum 128 bytes, and must conform to the following PCRE regular expression:
  /// [\p{Ll}\p{Lo}][\p{Ll}\p{Lo}\p{N}_-]{0,62}
  /// Label values are optional, must be between 1 and 63 characters long, have a
  /// UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE
  /// regular expression: [\p{Ll}\p{Lo}\p{N}_-]{0,63}
  /// No more than 64 labels can be associated with a given pipeline.
  /// An object containing a list of "key": value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Location where the Pipeline Job is to run
  final pulumi.Input<String?>? location,

  /// Specifies mapping configuration.
  /// Structure is documented below.
  final pulumi.Input<PipelineJobMappingPipelineJob?>? mappingPipelineJob,

  /// Specifies the name of the pipeline job. This field is user-assigned.
  final pulumi.Input<String?>? name,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Specifies reconciliation configuration.
  /// Structure is documented below.
  final pulumi.Input<PipelineJobReconciliationPipelineJob?>?
  reconciliationPipelineJob,

  /// The fully qualified name of this dataset
  final pulumi.Input<String?>? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backfillPipelineJob':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobBackfillPipelineJob,
            Map<String, dynamic>
          >(backfillPipelineJob, (value) => value.toMap()),
      'dataset': ?dataset,
      'deletionPolicy': ?deletionPolicy,
      'disableLineage': ?disableLineage,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'location': ?location,
      'mappingPipelineJob':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobMappingPipelineJob,
            Map<String, dynamic>
          >(mappingPipelineJob, (value) => value.toMap()),
      'name': ?name,
      'pulumiLabels': ?pulumiLabels,
      'reconciliationPipelineJob':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobReconciliationPipelineJob,
            Map<String, dynamic>
          >(reconciliationPipelineJob, (value) => value.toMap()),
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backfillPipelineJob: pulumi.decodeOptionalObjectInput(
        map['backfillPipelineJob'],
        PipelineJobBackfillPipelineJob.fromMap,
      ),
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disableLineage: pulumi.decodeOptionalInput(
        map['disableLineage'],
        pulumi.decodeBool,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mappingPipelineJob: pulumi.decodeOptionalObjectInput(
        map['mappingPipelineJob'],
        PipelineJobMappingPipelineJob.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciliationPipelineJob: pulumi.decodeOptionalObjectInput(
        map['reconciliationPipelineJob'],
        PipelineJobReconciliationPipelineJob.fromMap,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
    );
  }
}
