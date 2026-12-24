// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_job_dataproc_v1beta2.dart';
import 'hive_job_dataproc_v1beta2.dart';
import 'job_placement_dataproc_v1beta2.dart';
import 'job_reference_dataproc_v1beta2.dart';
import 'job_scheduling_dataproc_v1beta2.dart';
import 'pig_job_dataproc_v1beta2.dart';
import 'presto_job_dataproc_v1beta2.dart';
import 'py_spark_job_dataproc_v1beta2.dart';
import 'spark_job_dataproc_v1beta2.dart';
import 'spark_rjob_dataproc_v1beta2.dart';
import 'spark_sql_job_dataproc_v1beta2.dart';

/// {@template pulumi_dataproc_v1beta2_job_dataproc_v1beta2_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1beta2_job_dataproc_v1beta2_args_doc}
class const JobDataprocV1beta2Args({
  /// Optional. Job is a Hadoop job.
  final pulumi.Input<HadoopJobDataprocV1beta2?>? hadoopJob,

  /// Optional. Job is a Hive job.
  final pulumi.Input<HiveJobDataprocV1beta2?>? hiveJob,

  /// Optional. The labels to associate with this job. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values may be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a job.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Job is a Pig job.
  final pulumi.Input<PigJobDataprocV1beta2?>? pigJob,

  /// Job information, including how, when, and where to run the job.
  required final pulumi.Input<JobPlacementDataprocV1beta2> placement,

  /// Optional. Job is a Presto job.
  final pulumi.Input<PrestoJobDataprocV1beta2?>? prestoJob,
  final pulumi.Input<String?>? project,

  /// Optional. Job is a PySpark job.
  final pulumi.Input<PySparkJobDataprocV1beta2?>? pysparkJob,

  /// Optional. The fully qualified reference to the job, which can be used to obtain the equivalent REST path of the job resource. If this property is not specified when a job is created, the server generates a job_id.
  final pulumi.Input<JobReferenceDataprocV1beta2?>? reference,
  required final pulumi.Input<String> region,

  /// Optional. A unique id used to identify the request. If the server receives two SubmitJobRequest (https://cloud.google.com/dataproc/docs/reference/rpc/google.cloud.dataproc.v1beta2#google.cloud.dataproc.v1.SubmitJobRequest)s with the same id, then the second request will be ignored and the first Job created and stored in the backend is returned.It is recommended to always set this value to a UUID (https://en.wikipedia.org/wiki/Universally_unique_identifier).The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). The maximum length is 40 characters.
  final pulumi.Input<String?>? requestId,

  /// Optional. Job scheduling configuration.
  final pulumi.Input<JobSchedulingDataprocV1beta2?>? scheduling,

  /// Optional. Job is a Spark job.
  final pulumi.Input<SparkJobDataprocV1beta2?>? sparkJob,

  /// Optional. Job is a SparkR job.
  final pulumi.Input<SparkRJobDataprocV1beta2?>? sparkRJob,

  /// Optional. Job is a SparkSql job.
  final pulumi.Input<SparkSqlJobDataprocV1beta2?>? sparkSqlJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hadoopJob':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopJobDataprocV1beta2,
            Map<String, dynamic>
          >(hadoopJob, (value) => value.toMap()),
      'hiveJob':
          ?pulumi.Input.mapOptionalInputValue<
            HiveJobDataprocV1beta2,
            Map<String, dynamic>
          >(hiveJob, (value) => value.toMap()),
      'labels': ?labels,
      'pigJob':
          ?pulumi.Input.mapOptionalInputValue<
            PigJobDataprocV1beta2,
            Map<String, dynamic>
          >(pigJob, (value) => value.toMap()),
      'placement':
          pulumi.Input.mapInputValue<
            JobPlacementDataprocV1beta2,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'prestoJob':
          ?pulumi.Input.mapOptionalInputValue<
            PrestoJobDataprocV1beta2,
            Map<String, dynamic>
          >(prestoJob, (value) => value.toMap()),
      'project': ?project,
      'pysparkJob':
          ?pulumi.Input.mapOptionalInputValue<
            PySparkJobDataprocV1beta2,
            Map<String, dynamic>
          >(pysparkJob, (value) => value.toMap()),
      'reference':
          ?pulumi.Input.mapOptionalInputValue<
            JobReferenceDataprocV1beta2,
            Map<String, dynamic>
          >(reference, (value) => value.toMap()),
      'region': region,
      'requestId': ?requestId,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            JobSchedulingDataprocV1beta2,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'sparkJob':
          ?pulumi.Input.mapOptionalInputValue<
            SparkJobDataprocV1beta2,
            Map<String, dynamic>
          >(sparkJob, (value) => value.toMap()),
      'sparkRJob':
          ?pulumi.Input.mapOptionalInputValue<
            SparkRJobDataprocV1beta2,
            Map<String, dynamic>
          >(sparkRJob, (value) => value.toMap()),
      'sparkSqlJob':
          ?pulumi.Input.mapOptionalInputValue<
            SparkSqlJobDataprocV1beta2,
            Map<String, dynamic>
          >(sparkSqlJob, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hadoopJob: pulumi.decodeOptionalObjectInput(
        map['hadoopJob'],
        HadoopJobDataprocV1beta2.fromMap,
      ),
      hiveJob: pulumi.decodeOptionalObjectInput(
        map['hiveJob'],
        HiveJobDataprocV1beta2.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pigJob: pulumi.decodeOptionalObjectInput(
        map['pigJob'],
        PigJobDataprocV1beta2.fromMap,
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        JobPlacementDataprocV1beta2.fromMap,
      ),
      prestoJob: pulumi.decodeOptionalObjectInput(
        map['prestoJob'],
        PrestoJobDataprocV1beta2.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pysparkJob: pulumi.decodeOptionalObjectInput(
        map['pysparkJob'],
        PySparkJobDataprocV1beta2.fromMap,
      ),
      reference: pulumi.decodeOptionalObjectInput(
        map['reference'],
        JobReferenceDataprocV1beta2.fromMap,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        JobSchedulingDataprocV1beta2.fromMap,
      ),
      sparkJob: pulumi.decodeOptionalObjectInput(
        map['sparkJob'],
        SparkJobDataprocV1beta2.fromMap,
      ),
      sparkRJob: pulumi.decodeOptionalObjectInput(
        map['sparkRJob'],
        SparkRJobDataprocV1beta2.fromMap,
      ),
      sparkSqlJob: pulumi.decodeOptionalObjectInput(
        map['sparkSqlJob'],
        SparkSqlJobDataprocV1beta2.fromMap,
      ),
    );
  }
}
