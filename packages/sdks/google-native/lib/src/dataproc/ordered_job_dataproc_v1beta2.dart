// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_job_dataproc_v1beta2.dart';
import 'hive_job_dataproc_v1beta2.dart';
import 'job_scheduling_dataproc_v1beta2.dart';
import 'pig_job_dataproc_v1beta2.dart';
import 'presto_job_dataproc_v1beta2.dart';
import 'py_spark_job_dataproc_v1beta2.dart';
import 'spark_job_dataproc_v1beta2.dart';
import 'spark_rjob_dataproc_v1beta2.dart';
import 'spark_sql_job_dataproc_v1beta2.dart';

/// A job executed by the workflow.
class const OrderedJobDataprocV1beta2({
  /// Optional. Job is a Hadoop job.
  final pulumi.Input<HadoopJobDataprocV1beta2?>? hadoopJob,

  /// Optional. Job is a Hive job.
  final pulumi.Input<HiveJobDataprocV1beta2?>? hiveJob,

  /// Optional. The labels to associate with this job.Label keys must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}{0,62}Label values must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}\p{N}_-{0,63}No more than 32 labels can be associated with a given job.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Job is a Pig job.
  final pulumi.Input<PigJobDataprocV1beta2?>? pigJob,

  /// Optional. The optional list of prerequisite job step_ids. If not specified, the job will start at the beginning of workflow.
  final pulumi.Input<List<String>?>? prerequisiteStepIds,

  /// Optional. Job is a Presto job.
  final pulumi.Input<PrestoJobDataprocV1beta2?>? prestoJob,

  /// Optional. Job is a PySpark job.
  final pulumi.Input<PySparkJobDataprocV1beta2?>? pysparkJob,

  /// Optional. Job scheduling configuration.
  final pulumi.Input<JobSchedulingDataprocV1beta2?>? scheduling,

  /// Optional. Job is a Spark job.
  final pulumi.Input<SparkJobDataprocV1beta2?>? sparkJob,

  /// Optional. Job is a SparkR job.
  final pulumi.Input<SparkRJobDataprocV1beta2?>? sparkRJob,

  /// Optional. Job is a SparkSql job.
  final pulumi.Input<SparkSqlJobDataprocV1beta2?>? sparkSqlJob,

  /// The step id. The id must be unique among all jobs within the template.The step id is used as prefix for job id, as job goog-dataproc-workflow-step-id label, and in prerequisiteStepIds field from other steps.The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of between 3 and 50 characters.
  required final pulumi.Input<String> stepId,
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
      'prerequisiteStepIds': ?prerequisiteStepIds,
      'prestoJob':
          ?pulumi.Input.mapOptionalInputValue<
            PrestoJobDataprocV1beta2,
            Map<String, dynamic>
          >(prestoJob, (value) => value.toMap()),
      'pysparkJob':
          ?pulumi.Input.mapOptionalInputValue<
            PySparkJobDataprocV1beta2,
            Map<String, dynamic>
          >(pysparkJob, (value) => value.toMap()),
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
      'stepId': stepId,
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
      prerequisiteStepIds: pulumi.decodeOptionalInput(
        map['prerequisiteStepIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prestoJob: pulumi.decodeOptionalObjectInput(
        map['prestoJob'],
        PrestoJobDataprocV1beta2.fromMap,
      ),
      pysparkJob: pulumi.decodeOptionalObjectInput(
        map['pysparkJob'],
        PySparkJobDataprocV1beta2.fromMap,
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
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
    );
  }
}
