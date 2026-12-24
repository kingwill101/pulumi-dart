// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_job_response_dataproc_v1beta2.dart';
import 'hive_job_response_dataproc_v1beta2.dart';
import 'job_placement_response_dataproc_v1beta2.dart';
import 'job_reference_response_dataproc_v1beta2.dart';
import 'job_scheduling_response_dataproc_v1beta2.dart';
import 'job_status_response_dataproc_v1beta2.dart';
import 'pig_job_response_dataproc_v1beta2.dart';
import 'presto_job_response_dataproc_v1beta2.dart';
import 'py_spark_job_response_dataproc_v1beta2.dart';
import 'spark_job_response_dataproc_v1beta2.dart';
import 'spark_rjob_response_dataproc_v1beta2.dart';
import 'spark_sql_job_response_dataproc_v1beta2.dart';
import 'yarn_application_response_dataproc_v1beta2.dart';

/// Result data returned by getJob.
class const GetJobDataprocV1beta2Result({
  /// Indicates whether the job is completed. If the value is false, the job is still in progress. If true, the job is completed, and status.state field will indicate if it was successful, failed, or cancelled.
  final bool? done,

  /// If present, the location of miscellaneous control files which may be used as part of job setup and handling. If not present, control files may be placed in the same location as driver_output_uri.
  final String? driverControlFilesUri,

  /// A URI pointing to the location of the stdout of the job's driver program.
  final String? driverOutputResourceUri,

  /// Optional. Job is a Hadoop job.
  final HadoopJobResponseDataprocV1beta2? hadoopJob,

  /// Optional. Job is a Hive job.
  final HiveJobResponseDataprocV1beta2? hiveJob,

  /// A UUID that uniquely identifies a job within the project over time. This is in contrast to a user-settable reference.job_id that may be reused over time.
  final String? jobUuid,

  /// Optional. The labels to associate with this job. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values may be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a job.
  final Map<String, String>? labels,

  /// Optional. Job is a Pig job.
  final PigJobResponseDataprocV1beta2? pigJob,

  /// Job information, including how, when, and where to run the job.
  final JobPlacementResponseDataprocV1beta2? placement,

  /// Optional. Job is a Presto job.
  final PrestoJobResponseDataprocV1beta2? prestoJob,

  /// Optional. Job is a PySpark job.
  final PySparkJobResponseDataprocV1beta2? pysparkJob,

  /// Optional. The fully qualified reference to the job, which can be used to obtain the equivalent REST path of the job resource. If this property is not specified when a job is created, the server generates a job_id.
  final JobReferenceResponseDataprocV1beta2? reference,

  /// Optional. Job scheduling configuration.
  final JobSchedulingResponseDataprocV1beta2? scheduling,

  /// Optional. Job is a Spark job.
  final SparkJobResponseDataprocV1beta2? sparkJob,

  /// Optional. Job is a SparkR job.
  final SparkRJobResponseDataprocV1beta2? sparkRJob,

  /// Optional. Job is a SparkSql job.
  final SparkSqlJobResponseDataprocV1beta2? sparkSqlJob,

  /// The job status. Additional application-specific status information may be contained in the type_job and yarn_applications fields.
  final JobStatusResponseDataprocV1beta2? status,

  /// The previous job status.
  final List<JobStatusResponseDataprocV1beta2>? statusHistory,

  /// The email address of the user submitting the job. For jobs submitted on the cluster, the address is username@hostname.
  final String? submittedBy,

  /// The collection of YARN applications spun up by this job.Beta Feature: This report is available for testing purposes only. It may be changed before final release.
  final List<YarnApplicationResponseDataprocV1beta2>? yarnApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'done': ?done,
      'driverControlFilesUri': ?driverControlFilesUri,
      'driverOutputResourceUri': ?driverOutputResourceUri,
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
          pulumi.Input.encodeList<
            JobStatusResponseDataprocV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'submittedBy': ?submittedBy,
      'yarnApplications': ?switch (yarnApplications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            YarnApplicationResponseDataprocV1beta2,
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
      hadoopJob: pulumi.decodeNullableObject(
        map['hadoopJob'],
        HadoopJobResponseDataprocV1beta2.fromMap,
      ),
      hiveJob: pulumi.decodeNullableObject(
        map['hiveJob'],
        HiveJobResponseDataprocV1beta2.fromMap,
      ),
      jobUuid: pulumi.decodeOptional(map['jobUuid'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pigJob: pulumi.decodeNullableObject(
        map['pigJob'],
        PigJobResponseDataprocV1beta2.fromMap,
      ),
      placement: pulumi.decodeNullableObject(
        map['placement'],
        JobPlacementResponseDataprocV1beta2.fromMap,
      ),
      prestoJob: pulumi.decodeNullableObject(
        map['prestoJob'],
        PrestoJobResponseDataprocV1beta2.fromMap,
      ),
      pysparkJob: pulumi.decodeNullableObject(
        map['pysparkJob'],
        PySparkJobResponseDataprocV1beta2.fromMap,
      ),
      reference: pulumi.decodeNullableObject(
        map['reference'],
        JobReferenceResponseDataprocV1beta2.fromMap,
      ),
      scheduling: pulumi.decodeNullableObject(
        map['scheduling'],
        JobSchedulingResponseDataprocV1beta2.fromMap,
      ),
      sparkJob: pulumi.decodeNullableObject(
        map['sparkJob'],
        SparkJobResponseDataprocV1beta2.fromMap,
      ),
      sparkRJob: pulumi.decodeNullableObject(
        map['sparkRJob'],
        SparkRJobResponseDataprocV1beta2.fromMap,
      ),
      sparkSqlJob: pulumi.decodeNullableObject(
        map['sparkSqlJob'],
        SparkSqlJobResponseDataprocV1beta2.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        JobStatusResponseDataprocV1beta2.fromMap,
      ),
      statusHistory: pulumi.decodeOptional(
        map['statusHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          JobStatusResponseDataprocV1beta2.fromMap,
        ),
      ),
      submittedBy: pulumi.decodeOptional(
        map['submittedBy'],
        pulumi.decodeString,
      ),
      yarnApplications: pulumi.decodeOptional(
        map['yarnApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          YarnApplicationResponseDataprocV1beta2.fromMap,
        ),
      ),
    );
  }
}
