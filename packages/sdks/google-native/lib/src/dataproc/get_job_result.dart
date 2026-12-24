// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'driver_scheduling_config_response.dart';
import 'flink_job_response.dart';
import 'hadoop_job_response.dart';
import 'hive_job_response.dart';
import 'job_placement_response.dart';
import 'job_reference_response.dart';
import 'job_scheduling_response.dart';
import 'job_status_response.dart';
import 'pig_job_response.dart';
import 'presto_job_response.dart';
import 'py_spark_job_response.dart';
import 'spark_job_response.dart';
import 'spark_rjob_response.dart';
import 'spark_sql_job_response.dart';
import 'trino_job_response.dart';
import 'yarn_application_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// Indicates whether the job is completed. If the value is false, the job is still in progress. If true, the job is completed, and status.state field will indicate if it was successful, failed, or cancelled.
  final bool? done,

  /// If present, the location of miscellaneous control files which can be used as part of job setup and handling. If not present, control files might be placed in the same location as driver_output_uri.
  final String? driverControlFilesUri,

  /// A URI pointing to the location of the stdout of the job's driver program.
  final String? driverOutputResourceUri,

  /// Optional. Driver scheduling configuration.
  final DriverSchedulingConfigResponse? driverSchedulingConfig,

  /// Optional. Job is a Flink job.
  final FlinkJobResponse? flinkJob,

  /// Optional. Job is a Hadoop job.
  final HadoopJobResponse? hadoopJob,

  /// Optional. Job is a Hive job.
  final HiveJobResponse? hiveJob,

  /// A UUID that uniquely identifies a job within the project over time. This is in contrast to a user-settable reference.job_id that might be reused over time.
  final String? jobUuid,

  /// Optional. The labels to associate with this job. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values can be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a job.
  final Map<String, String>? labels,

  /// Optional. Job is a Pig job.
  final PigJobResponse? pigJob,

  /// Job information, including how, when, and where to run the job.
  final JobPlacementResponse? placement,

  /// Optional. Job is a Presto job.
  final PrestoJobResponse? prestoJob,

  /// Optional. Job is a PySpark job.
  final PySparkJobResponse? pysparkJob,

  /// Optional. The fully qualified reference to the job, which can be used to obtain the equivalent REST path of the job resource. If this property is not specified when a job is created, the server generates a job_id.
  final JobReferenceResponse? reference,

  /// Optional. Job scheduling configuration.
  final JobSchedulingResponse? scheduling,

  /// Optional. Job is a Spark job.
  final SparkJobResponse? sparkJob,

  /// Optional. Job is a SparkR job.
  final SparkRJobResponse? sparkRJob,

  /// Optional. Job is a SparkSql job.
  final SparkSqlJobResponse? sparkSqlJob,

  /// The job status. Additional application-specific status information might be contained in the type_job and yarn_applications fields.
  final JobStatusResponse? status,

  /// The previous job status.
  final List<JobStatusResponse>? statusHistory,

  /// Optional. Job is a Trino job.
  final TrinoJobResponse? trinoJob,

  /// The collection of YARN applications spun up by this job.Beta Feature: This report is available for testing purposes only. It might be changed before final release.
  final List<YarnApplicationResponse>? yarnApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'done': ?done,
      'driverControlFilesUri': ?driverControlFilesUri,
      'driverOutputResourceUri': ?driverOutputResourceUri,
      'driverSchedulingConfig': ?driverSchedulingConfig?.toMap(),
      'flinkJob': ?flinkJob?.toMap(),
      'hadoopJob': ?hadoopJob?.toMap(),
      'hiveJob': ?hiveJob?.toMap(),
      'jobUuid': ?jobUuid,
      'labels': ?labels,
      'pigJob': ?pigJob?.toMap(),
      'placement': ?placement?.toMap(),
      'prestoJob': ?prestoJob?.toMap(),
      'pysparkJob': ?pysparkJob?.toMap(),
      'reference': ?reference?.toMap(),
      'scheduling': ?scheduling?.toMap(),
      'sparkJob': ?sparkJob?.toMap(),
      'sparkRJob': ?sparkRJob?.toMap(),
      'sparkSqlJob': ?sparkSqlJob?.toMap(),
      'status': ?status?.toMap(),
      'statusHistory': ?switch (statusHistory) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<JobStatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'trinoJob': ?trinoJob?.toMap(),
      'yarnApplications': ?switch (yarnApplications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            YarnApplicationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      done: pulumi.decodeOptional(map['done'], pulumi.decodeBool),
      driverControlFilesUri: pulumi.decodeOptional(
        map['driverControlFilesUri'],
        pulumi.decodeString,
      ),
      driverOutputResourceUri: pulumi.decodeOptional(
        map['driverOutputResourceUri'],
        pulumi.decodeString,
      ),
      driverSchedulingConfig: pulumi.decodeNullableObject(
        map['driverSchedulingConfig'],
        DriverSchedulingConfigResponse.fromMap,
      ),
      flinkJob: pulumi.decodeNullableObject(
        map['flinkJob'],
        FlinkJobResponse.fromMap,
      ),
      hadoopJob: pulumi.decodeNullableObject(
        map['hadoopJob'],
        HadoopJobResponse.fromMap,
      ),
      hiveJob: pulumi.decodeNullableObject(
        map['hiveJob'],
        HiveJobResponse.fromMap,
      ),
      jobUuid: pulumi.decodeOptional(map['jobUuid'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pigJob: pulumi.decodeNullableObject(
        map['pigJob'],
        PigJobResponse.fromMap,
      ),
      placement: pulumi.decodeNullableObject(
        map['placement'],
        JobPlacementResponse.fromMap,
      ),
      prestoJob: pulumi.decodeNullableObject(
        map['prestoJob'],
        PrestoJobResponse.fromMap,
      ),
      pysparkJob: pulumi.decodeNullableObject(
        map['pysparkJob'],
        PySparkJobResponse.fromMap,
      ),
      reference: pulumi.decodeNullableObject(
        map['reference'],
        JobReferenceResponse.fromMap,
      ),
      scheduling: pulumi.decodeNullableObject(
        map['scheduling'],
        JobSchedulingResponse.fromMap,
      ),
      sparkJob: pulumi.decodeNullableObject(
        map['sparkJob'],
        SparkJobResponse.fromMap,
      ),
      sparkRJob: pulumi.decodeNullableObject(
        map['sparkRJob'],
        SparkRJobResponse.fromMap,
      ),
      sparkSqlJob: pulumi.decodeNullableObject(
        map['sparkSqlJob'],
        SparkSqlJobResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        JobStatusResponse.fromMap,
      ),
      statusHistory: pulumi.decodeOptional(
        map['statusHistory'],
        (value) => pulumi.decodeObjectList(value, JobStatusResponse.fromMap),
      ),
      trinoJob: pulumi.decodeNullableObject(
        map['trinoJob'],
        TrinoJobResponse.fromMap,
      ),
      yarnApplications: pulumi.decodeOptional(
        map['yarnApplications'],
        (value) =>
            pulumi.decodeObjectList(value, YarnApplicationResponse.fromMap),
      ),
    );
  }
}
