// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flink_job.dart';
import 'hadoop_job.dart';
import 'hive_job.dart';
import 'job_scheduling.dart';
import 'pig_job.dart';
import 'presto_job.dart';
import 'py_spark_job.dart';
import 'spark_job.dart';
import 'spark_rjob.dart';
import 'spark_sql_job.dart';
import 'trino_job.dart';

/// A job executed by the workflow.
class const OrderedJob({
  /// Optional. Job is a Flink job.
  final pulumi.Input<FlinkJob?>? flinkJob,

  /// Optional. Job is a Hadoop job.
  final pulumi.Input<HadoopJob?>? hadoopJob,

  /// Optional. Job is a Hive job.
  final pulumi.Input<HiveJob?>? hiveJob,

  /// Optional. The labels to associate with this job.Label keys must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}{0,62}Label values must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}\p{N}_-{0,63}No more than 32 labels can be associated with a given job.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Job is a Pig job.
  final pulumi.Input<PigJob?>? pigJob,

  /// Optional. The optional list of prerequisite job step_ids. If not specified, the job will start at the beginning of workflow.
  final pulumi.Input<List<String>?>? prerequisiteStepIds,

  /// Optional. Job is a Presto job.
  final pulumi.Input<PrestoJob?>? prestoJob,

  /// Optional. Job is a PySpark job.
  final pulumi.Input<PySparkJob?>? pysparkJob,

  /// Optional. Job scheduling configuration.
  final pulumi.Input<JobScheduling?>? scheduling,

  /// Optional. Job is a Spark job.
  final pulumi.Input<SparkJob?>? sparkJob,

  /// Optional. Job is a SparkR job.
  final pulumi.Input<SparkRJob?>? sparkRJob,

  /// Optional. Job is a SparkSql job.
  final pulumi.Input<SparkSqlJob?>? sparkSqlJob,

  /// The step id. The id must be unique among all jobs within the template.The step id is used as prefix for job id, as job goog-dataproc-workflow-step-id label, and in prerequisiteStepIds field from other steps.The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of between 3 and 50 characters.
  required final pulumi.Input<String> stepId,

  /// Optional. Job is a Trino job.
  final pulumi.Input<TrinoJob?>? trinoJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'prerequisiteStepIds': ?prerequisiteStepIds,
      'prestoJob':
          ?pulumi.Input.mapOptionalInputValue<PrestoJob, Map<String, dynamic>>(
            prestoJob,
            (value) => value.toMap(),
          ),
      'pysparkJob':
          ?pulumi.Input.mapOptionalInputValue<PySparkJob, Map<String, dynamic>>(
            pysparkJob,
            (value) => value.toMap(),
          ),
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
      'stepId': stepId,
      'trinoJob':
          ?pulumi.Input.mapOptionalInputValue<TrinoJob, Map<String, dynamic>>(
            trinoJob,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      prerequisiteStepIds: pulumi.decodeOptionalInput(
        map['prerequisiteStepIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prestoJob: pulumi.decodeOptionalObjectInput(
        map['prestoJob'],
        PrestoJob.fromMap,
      ),
      pysparkJob: pulumi.decodeOptionalObjectInput(
        map['pysparkJob'],
        PySparkJob.fromMap,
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
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
      trinoJob: pulumi.decodeOptionalObjectInput(
        map['trinoJob'],
        TrinoJob.fromMap,
      ),
    );
  }
}
