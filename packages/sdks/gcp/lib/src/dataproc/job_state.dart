// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_hadoop_config.dart';
import 'job_hive_config.dart';
import 'job_pig_config.dart';
import 'job_placement.dart';
import 'job_presto_config.dart';
import 'job_pyspark_config.dart';
import 'job_reference.dart';
import 'job_scheduling.dart';
import 'job_spark_config.dart';
import 'job_sparksql_config.dart';
import 'job_status.dart';

/// Input properties used for looking up and filtering Job resources.
class const JobState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// If present, the location of miscellaneous control files which may be used as part of job setup and handling. If not present, control files may be placed in the same location as driver_output_uri.
  final pulumi.Input<String?>? driverControlsFilesUri,

  /// A URI pointing to the location of the stdout of the job's driver program.
  final pulumi.Input<String?>? driverOutputResourceUri,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  ///
  /// * `scheduling.max_failures_per_hour` - (Required) Maximum number of times per hour a driver may be restarted as a result of driver exiting with non-zero code before job is reported failed.
  ///
  /// * `scheduling.max_failures_total` - (Required) Maximum number of times in total a driver may be restarted as a result of driver exiting with non-zero code before job is reported failed.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// By default, you can only delete inactive jobs within
  /// Dataproc. Setting this to true, and calling destroy, will ensure that the
  /// job is first cancelled before issuing the delete.
  final pulumi.Input<bool?>? forceDelete,

  /// Submits a Hadoop job to the cluster. Structure is documented below.
  final pulumi.Input<JobHadoopConfig?>? hadoopConfig,

  /// Submits a Hive job to the cluster. Structure is documented below.
  final pulumi.Input<JobHiveConfig?>? hiveConfig,

  /// The list of labels (key/value pairs) to add to the job.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Submits a Pig job to the cluster. Structure is documented below.
  final pulumi.Input<JobPigConfig?>? pigConfig,

  /// The config of job placement.
  final pulumi.Input<JobPlacement?>? placement,

  /// Submits a Presto job to the cluster. Structure is documented below.
  ///
  /// - - -
  final pulumi.Input<JobPrestoConfig?>? prestoConfig,

  /// The project in which the `cluster` can be found and jobs
  /// subsequently run against. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Submits a PySpark job to the cluster. Structure is documented below.
  final pulumi.Input<JobPysparkConfig?>? pysparkConfig,

  /// The reference of the job
  final pulumi.Input<JobReference?>? reference,

  /// The Cloud Dataproc region. This essentially determines which clusters are available
  /// for this job to be submitted to. If not specified, defaults to `global`.
  final pulumi.Input<String?>? region,

  /// Optional. Job scheduling configuration.
  final pulumi.Input<JobScheduling?>? scheduling,

  /// Submits a Spark job to the cluster. Structure is documented below.
  final pulumi.Input<JobSparkConfig?>? sparkConfig,

  /// Submits a Spark SQL job to the cluster. Structure is documented below.
  final pulumi.Input<JobSparksqlConfig?>? sparksqlConfig,

  /// The status of the job.
  final pulumi.Input<List<JobStatus>?>? statuses,

  /// If set to true, Terraform will wait for the job to reach a terminal state (`DONE`, `ERROR`, `CANCELLED`, `ATTEMPT_FAILURE`). Otherwise, Terraform will consider the job 'created' once it is in the `RUNNING` state.
  final pulumi.Input<bool?>? waitForCompletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'driverControlsFilesUri': ?driverControlsFilesUri,
      'driverOutputResourceUri': ?driverOutputResourceUri,
      'effectiveLabels': ?effectiveLabels,
      'forceDelete': ?forceDelete,
      'hadoopConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobHadoopConfig,
            Map<String, dynamic>
          >(hadoopConfig, (value) => value.toMap()),
      'hiveConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobHiveConfig,
            Map<String, dynamic>
          >(hiveConfig, (value) => value.toMap()),
      'labels': ?labels,
      'pigConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobPigConfig,
            Map<String, dynamic>
          >(pigConfig, (value) => value.toMap()),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            JobPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'prestoConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobPrestoConfig,
            Map<String, dynamic>
          >(prestoConfig, (value) => value.toMap()),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'pysparkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobPysparkConfig,
            Map<String, dynamic>
          >(pysparkConfig, (value) => value.toMap()),
      'reference':
          ?pulumi.Input.mapOptionalInputValue<
            JobReference,
            Map<String, dynamic>
          >(reference, (value) => value.toMap()),
      'region': ?region,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            JobScheduling,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'sparkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobSparkConfig,
            Map<String, dynamic>
          >(sparkConfig, (value) => value.toMap()),
      'sparksqlConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobSparksqlConfig,
            Map<String, dynamic>
          >(sparksqlConfig, (value) => value.toMap()),
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) => pulumi.Input.encodeList<JobStatus, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'waitForCompletion': ?waitForCompletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      driverControlsFilesUri: pulumi.decodeOptionalInput(
        map['driverControlsFilesUri'],
        pulumi.decodeString,
      ),
      driverOutputResourceUri: pulumi.decodeOptionalInput(
        map['driverOutputResourceUri'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      hadoopConfig: pulumi.decodeOptionalObjectInput(
        map['hadoopConfig'],
        JobHadoopConfig.fromMap,
      ),
      hiveConfig: pulumi.decodeOptionalObjectInput(
        map['hiveConfig'],
        JobHiveConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pigConfig: pulumi.decodeOptionalObjectInput(
        map['pigConfig'],
        JobPigConfig.fromMap,
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        JobPlacement.fromMap,
      ),
      prestoConfig: pulumi.decodeOptionalObjectInput(
        map['prestoConfig'],
        JobPrestoConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pysparkConfig: pulumi.decodeOptionalObjectInput(
        map['pysparkConfig'],
        JobPysparkConfig.fromMap,
      ),
      reference: pulumi.decodeOptionalObjectInput(
        map['reference'],
        JobReference.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        JobScheduling.fromMap,
      ),
      sparkConfig: pulumi.decodeOptionalObjectInput(
        map['sparkConfig'],
        JobSparkConfig.fromMap,
      ),
      sparksqlConfig: pulumi.decodeOptionalObjectInput(
        map['sparksqlConfig'],
        JobSparksqlConfig.fromMap,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(value, JobStatus.fromMap),
      ),
      waitForCompletion: pulumi.decodeOptionalInput(
        map['waitForCompletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
