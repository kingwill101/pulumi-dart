// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flink_job_response.dart';
import 'hadoop_job_response.dart';
import 'hive_job_response.dart';
import 'job_scheduling_response.dart';
import 'pig_job_response.dart';
import 'presto_job_response.dart';
import 'py_spark_job_response.dart';
import 'spark_job_response.dart';
import 'spark_rjob_response.dart';
import 'spark_sql_job_response.dart';
import 'trino_job_response.dart';

/// A job executed by the workflow.
class const OrderedJobResponse({
  /// Optional. Job is a Flink job.
  required final pulumi.Input<FlinkJobResponse> flinkJob,

  /// Optional. Job is a Hadoop job.
  required final pulumi.Input<HadoopJobResponse> hadoopJob,

  /// Optional. Job is a Hive job.
  required final pulumi.Input<HiveJobResponse> hiveJob,

  /// Optional. The labels to associate with this job.Label keys must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}{0,62}Label values must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}\p{N}_-{0,63}No more than 32 labels can be associated with a given job.
  required final pulumi.Input<Map<String, String>> labels,

  /// Optional. Job is a Pig job.
  required final pulumi.Input<PigJobResponse> pigJob,

  /// Optional. The optional list of prerequisite job step_ids. If not specified, the job will start at the beginning of workflow.
  required final pulumi.Input<List<String>> prerequisiteStepIds,

  /// Optional. Job is a Presto job.
  required final pulumi.Input<PrestoJobResponse> prestoJob,

  /// Optional. Job is a PySpark job.
  required final pulumi.Input<PySparkJobResponse> pysparkJob,

  /// Optional. Job scheduling configuration.
  required final pulumi.Input<JobSchedulingResponse> scheduling,

  /// Optional. Job is a Spark job.
  required final pulumi.Input<SparkJobResponse> sparkJob,

  /// Optional. Job is a SparkR job.
  required final pulumi.Input<SparkRJobResponse> sparkRJob,

  /// Optional. Job is a SparkSql job.
  required final pulumi.Input<SparkSqlJobResponse> sparkSqlJob,

  /// The step id. The id must be unique among all jobs within the template.The step id is used as prefix for job id, as job goog-dataproc-workflow-step-id label, and in prerequisiteStepIds field from other steps.The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of between 3 and 50 characters.
  required final pulumi.Input<String> stepId,

  /// Optional. Job is a Trino job.
  required final pulumi.Input<TrinoJobResponse> trinoJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flinkJob':
          pulumi.Input.mapInputValue<FlinkJobResponse, Map<String, dynamic>>(
            flinkJob,
            (value) => value.toMap(),
          ),
      'hadoopJob':
          pulumi.Input.mapInputValue<HadoopJobResponse, Map<String, dynamic>>(
            hadoopJob,
            (value) => value.toMap(),
          ),
      'hiveJob':
          pulumi.Input.mapInputValue<HiveJobResponse, Map<String, dynamic>>(
            hiveJob,
            (value) => value.toMap(),
          ),
      'labels': labels,
      'pigJob':
          pulumi.Input.mapInputValue<PigJobResponse, Map<String, dynamic>>(
            pigJob,
            (value) => value.toMap(),
          ),
      'prerequisiteStepIds': prerequisiteStepIds,
      'prestoJob':
          pulumi.Input.mapInputValue<PrestoJobResponse, Map<String, dynamic>>(
            prestoJob,
            (value) => value.toMap(),
          ),
      'pysparkJob':
          pulumi.Input.mapInputValue<PySparkJobResponse, Map<String, dynamic>>(
            pysparkJob,
            (value) => value.toMap(),
          ),
      'scheduling':
          pulumi.Input.mapInputValue<
            JobSchedulingResponse,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'sparkJob':
          pulumi.Input.mapInputValue<SparkJobResponse, Map<String, dynamic>>(
            sparkJob,
            (value) => value.toMap(),
          ),
      'sparkRJob':
          pulumi.Input.mapInputValue<SparkRJobResponse, Map<String, dynamic>>(
            sparkRJob,
            (value) => value.toMap(),
          ),
      'sparkSqlJob':
          pulumi.Input.mapInputValue<SparkSqlJobResponse, Map<String, dynamic>>(
            sparkSqlJob,
            (value) => value.toMap(),
          ),
      'stepId': stepId,
      'trinoJob':
          pulumi.Input.mapInputValue<TrinoJobResponse, Map<String, dynamic>>(
            trinoJob,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flinkJob: pulumi.decodeObjectInput(
        map['flinkJob'],
        FlinkJobResponse.fromMap,
      ),
      hadoopJob: pulumi.decodeObjectInput(
        map['hadoopJob'],
        HadoopJobResponse.fromMap,
      ),
      hiveJob: pulumi.decodeObjectInput(
        map['hiveJob'],
        HiveJobResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pigJob: pulumi.decodeObjectInput(map['pigJob'], PigJobResponse.fromMap),
      prerequisiteStepIds: pulumi.decodeInput(
        map['prerequisiteStepIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prestoJob: pulumi.decodeObjectInput(
        map['prestoJob'],
        PrestoJobResponse.fromMap,
      ),
      pysparkJob: pulumi.decodeObjectInput(
        map['pysparkJob'],
        PySparkJobResponse.fromMap,
      ),
      scheduling: pulumi.decodeObjectInput(
        map['scheduling'],
        JobSchedulingResponse.fromMap,
      ),
      sparkJob: pulumi.decodeObjectInput(
        map['sparkJob'],
        SparkJobResponse.fromMap,
      ),
      sparkRJob: pulumi.decodeObjectInput(
        map['sparkRJob'],
        SparkRJobResponse.fromMap,
      ),
      sparkSqlJob: pulumi.decodeObjectInput(
        map['sparkSqlJob'],
        SparkSqlJobResponse.fromMap,
      ),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
      trinoJob: pulumi.decodeObjectInput(
        map['trinoJob'],
        TrinoJobResponse.fromMap,
      ),
    );
  }
}
