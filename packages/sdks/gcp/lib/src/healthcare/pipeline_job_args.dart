// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_job_backfill_pipeline_job.dart';
import 'pipeline_job_mapping_pipeline_job.dart';
import 'pipeline_job_reconciliation_pipeline_job.dart';

/// {@template pulumi_healthcare_pipeline_job_pipeline_job_args_doc}
/// The set of arguments for PipelineJob.
/// {@endtemplate}
/// {@macro pulumi_healthcare_pipeline_job_pipeline_job_args_doc}
class const PipelineJobArgs({
  /// Specifies the backfill configuration.
  /// Structure is documented below.
  final pulumi.Input<PipelineJobBackfillPipelineJob?>? backfillPipelineJob,

  /// Healthcare Dataset under which the Pipeline Job is to run
  required final pulumi.Input<String> dataset,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// If true, disables writing lineage for the pipeline.
  final pulumi.Input<bool?>? disableLineage,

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
  required final pulumi.Input<String> location,

  /// Specifies mapping configuration.
  /// Structure is documented below.
  final pulumi.Input<PipelineJobMappingPipelineJob?>? mappingPipelineJob,

  /// Specifies the name of the pipeline job. This field is user-assigned.
  final pulumi.Input<String?>? name,

  /// Specifies reconciliation configuration.
  /// Structure is documented below.
  final pulumi.Input<PipelineJobReconciliationPipelineJob?>?
  reconciliationPipelineJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backfillPipelineJob':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobBackfillPipelineJob,
            Map<String, dynamic>
          >(backfillPipelineJob, (value) => value.toMap()),
      'dataset': dataset,
      'deletionPolicy': ?deletionPolicy,
      'disableLineage': ?disableLineage,
      'labels': ?labels,
      'location': location,
      'mappingPipelineJob':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobMappingPipelineJob,
            Map<String, dynamic>
          >(mappingPipelineJob, (value) => value.toMap()),
      'name': ?name,
      'reconciliationPipelineJob':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobReconciliationPipelineJob,
            Map<String, dynamic>
          >(reconciliationPipelineJob, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backfillPipelineJob: pulumi.decodeOptionalObjectInput(
        map['backfillPipelineJob'],
        PipelineJobBackfillPipelineJob.fromMap,
      ),
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disableLineage: pulumi.decodeOptionalInput(
        map['disableLineage'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mappingPipelineJob: pulumi.decodeOptionalObjectInput(
        map['mappingPipelineJob'],
        PipelineJobMappingPipelineJob.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      reconciliationPipelineJob: pulumi.decodeOptionalObjectInput(
        map['reconciliationPipelineJob'],
        PipelineJobReconciliationPipelineJob.fromMap,
      ),
    );
  }
}
