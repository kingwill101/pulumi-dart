// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'driver_scheduling_config.dart';
import 'flink_job.dart';
import 'hadoop_job.dart';
import 'hive_job.dart';
import 'job_placement.dart';
import 'job_reference.dart';
import 'job_scheduling.dart';
import 'pig_job.dart';
import 'presto_job.dart';
import 'py_spark_job.dart';
import 'spark_job.dart';
import 'spark_rjob.dart';
import 'spark_sql_job.dart';
import 'trino_job.dart';

/// {@template pulumi_dataproc_v1_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_job_args_doc}
class const JobArgs({
  /// Optional. Driver scheduling configuration.
  final pulumi.Input<DriverSchedulingConfig?>? driverSchedulingConfig,

  /// Optional. Job is a Flink job.
  final pulumi.Input<FlinkJob?>? flinkJob,

  /// Optional. Job is a Hadoop job.
  final pulumi.Input<HadoopJob?>? hadoopJob,

  /// Optional. Job is a Hive job.
  final pulumi.Input<HiveJob?>? hiveJob,

  /// Optional. The labels to associate with this job. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values can be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a job.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Job is a Pig job.
  final pulumi.Input<PigJob?>? pigJob,

  /// Job information, including how, when, and where to run the job.
  required final pulumi.Input<JobPlacement> placement,

  /// Optional. Job is a Presto job.
  final pulumi.Input<PrestoJob?>? prestoJob,
  final pulumi.Input<String?>? project,

  /// Optional. Job is a PySpark job.
  final pulumi.Input<PySparkJob?>? pysparkJob,

  /// Optional. The fully qualified reference to the job, which can be used to obtain the equivalent REST path of the job resource. If this property is not specified when a job is created, the server generates a job_id.
  final pulumi.Input<JobReference?>? reference,
  required final pulumi.Input<String> region,

  /// Optional. A unique id used to identify the request. If the server receives two SubmitJobRequest (https://cloud.google.com/dataproc/docs/reference/rpc/google.cloud.dataproc.v1#google.cloud.dataproc.v1.SubmitJobRequest)s with the same id, then the second request will be ignored and the first Job created and stored in the backend is returned.It is recommended to always set this value to a UUID (https://en.wikipedia.org/wiki/Universally_unique_identifier).The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). The maximum length is 40 characters.
  final pulumi.Input<String?>? requestId,

  /// Optional. Job scheduling configuration.
  final pulumi.Input<JobScheduling?>? scheduling,

  /// Optional. Job is a Spark job.
  final pulumi.Input<SparkJob?>? sparkJob,

  /// Optional. Job is a SparkR job.
  final pulumi.Input<SparkRJob?>? sparkRJob,

  /// Optional. Job is a SparkSql job.
  final pulumi.Input<SparkSqlJob?>? sparkSqlJob,

  /// Optional. Job is a Trino job.
  final pulumi.Input<TrinoJob?>? trinoJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driverSchedulingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DriverSchedulingConfig,
            Map<String, dynamic>
          >(driverSchedulingConfig, (value) => value.toMap()),
      'flinkJob':
          ?pulumi.Input.mapOptionalInputValue<FlinkJob, Map<String, dynamic>>(
            flinkJob,
            (value) => value.toMap(),
          ),
      'hadoopJob':
          ?pulumi.Input.mapOptionalInputValue<HadoopJob, Map<String, dynamic>>(
            hadoopJob,
            (value) => value.toMap(),
          ),
      'hiveJob':
          ?pulumi.Input.mapOptionalInputValue<HiveJob, Map<String, dynamic>>(
            hiveJob,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'pigJob':
          ?pulumi.Input.mapOptionalInputValue<PigJob, Map<String, dynamic>>(
            pigJob,
            (value) => value.toMap(),
          ),
      'placement':
          pulumi.Input.mapInputValue<JobPlacement, Map<String, dynamic>>(
            placement,
            (value) => value.toMap(),
          ),
      'prestoJob':
          ?pulumi.Input.mapOptionalInputValue<PrestoJob, Map<String, dynamic>>(
            prestoJob,
            (value) => value.toMap(),
          ),
      'project': ?project,
      'pysparkJob':
          ?pulumi.Input.mapOptionalInputValue<PySparkJob, Map<String, dynamic>>(
            pysparkJob,
            (value) => value.toMap(),
          ),
      'reference':
          ?pulumi.Input.mapOptionalInputValue<
            JobReference,
            Map<String, dynamic>
          >(reference, (value) => value.toMap()),
      'region': region,
      'requestId': ?requestId,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            JobScheduling,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'sparkJob':
          ?pulumi.Input.mapOptionalInputValue<SparkJob, Map<String, dynamic>>(
            sparkJob,
            (value) => value.toMap(),
          ),
      'sparkRJob':
          ?pulumi.Input.mapOptionalInputValue<SparkRJob, Map<String, dynamic>>(
            sparkRJob,
            (value) => value.toMap(),
          ),
      'sparkSqlJob':
          ?pulumi.Input.mapOptionalInputValue<
            SparkSqlJob,
            Map<String, dynamic>
          >(sparkSqlJob, (value) => value.toMap()),
      'trinoJob':
          ?pulumi.Input.mapOptionalInputValue<TrinoJob, Map<String, dynamic>>(
            trinoJob,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driverSchedulingConfig: pulumi.decodeOptionalObjectInput(
        map['driverSchedulingConfig'],
        DriverSchedulingConfig.fromMap,
      ),
      flinkJob: pulumi.decodeOptionalObjectInput(
        map['flinkJob'],
        FlinkJob.fromMap,
      ),
      hadoopJob: pulumi.decodeOptionalObjectInput(
        map['hadoopJob'],
        HadoopJob.fromMap,
      ),
      hiveJob: pulumi.decodeOptionalObjectInput(
        map['hiveJob'],
        HiveJob.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pigJob: pulumi.decodeOptionalObjectInput(map['pigJob'], PigJob.fromMap),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        JobPlacement.fromMap,
      ),
      prestoJob: pulumi.decodeOptionalObjectInput(
        map['prestoJob'],
        PrestoJob.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pysparkJob: pulumi.decodeOptionalObjectInput(
        map['pysparkJob'],
        PySparkJob.fromMap,
      ),
      reference: pulumi.decodeOptionalObjectInput(
        map['reference'],
        JobReference.fromMap,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        JobScheduling.fromMap,
      ),
      sparkJob: pulumi.decodeOptionalObjectInput(
        map['sparkJob'],
        SparkJob.fromMap,
      ),
      sparkRJob: pulumi.decodeOptionalObjectInput(
        map['sparkRJob'],
        SparkRJob.fromMap,
      ),
      sparkSqlJob: pulumi.decodeOptionalObjectInput(
        map['sparkSqlJob'],
        SparkSqlJob.fromMap,
      ),
      trinoJob: pulumi.decodeOptionalObjectInput(
        map['trinoJob'],
        TrinoJob.fromMap,
      ),
    );
  }
}
