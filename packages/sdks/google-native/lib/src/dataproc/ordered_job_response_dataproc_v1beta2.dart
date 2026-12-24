// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_job_response_dataproc_v1beta2.dart';
import 'hive_job_response_dataproc_v1beta2.dart';
import 'job_scheduling_response_dataproc_v1beta2.dart';
import 'pig_job_response_dataproc_v1beta2.dart';
import 'presto_job_response_dataproc_v1beta2.dart';
import 'py_spark_job_response_dataproc_v1beta2.dart';
import 'spark_job_response_dataproc_v1beta2.dart';
import 'spark_rjob_response_dataproc_v1beta2.dart';
import 'spark_sql_job_response_dataproc_v1beta2.dart';

/// A job executed by the workflow.
class const OrderedJobResponseDataprocV1beta2({
  /// Optional. Job is a Hadoop job.
  required final pulumi.Input<HadoopJobResponseDataprocV1beta2> hadoopJob,

  /// Optional. Job is a Hive job.
  required final pulumi.Input<HiveJobResponseDataprocV1beta2> hiveJob,

  /// Optional. The labels to associate with this job.Label keys must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}{0,62}Label values must be between 1 and 63 characters long, and must conform to the following regular expression: \p{Ll}\p{Lo}\p{N}_-{0,63}No more than 32 labels can be associated with a given job.
  required final pulumi.Input<Map<String, String>> labels,

  /// Optional. Job is a Pig job.
  required final pulumi.Input<PigJobResponseDataprocV1beta2> pigJob,

  /// Optional. The optional list of prerequisite job step_ids. If not specified, the job will start at the beginning of workflow.
  required final pulumi.Input<List<String>> prerequisiteStepIds,

  /// Optional. Job is a Presto job.
  required final pulumi.Input<PrestoJobResponseDataprocV1beta2> prestoJob,

  /// Optional. Job is a PySpark job.
  required final pulumi.Input<PySparkJobResponseDataprocV1beta2> pysparkJob,

  /// Optional. Job scheduling configuration.
  required final pulumi.Input<JobSchedulingResponseDataprocV1beta2> scheduling,

  /// Optional. Job is a Spark job.
  required final pulumi.Input<SparkJobResponseDataprocV1beta2> sparkJob,

  /// Optional. Job is a SparkR job.
  required final pulumi.Input<SparkRJobResponseDataprocV1beta2> sparkRJob,

  /// Optional. Job is a SparkSql job.
  required final pulumi.Input<SparkSqlJobResponseDataprocV1beta2> sparkSqlJob,

  /// The step id. The id must be unique among all jobs within the template.The step id is used as prefix for job id, as job goog-dataproc-workflow-step-id label, and in prerequisiteStepIds field from other steps.The id must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of between 3 and 50 characters.
  required final pulumi.Input<String> stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hadoopJob':
          pulumi.Input.mapInputValue<
            HadoopJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(hadoopJob, (value) => value.toMap()),
      'hiveJob':
          pulumi.Input.mapInputValue<
            HiveJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(hiveJob, (value) => value.toMap()),
      'labels': labels,
      'pigJob':
          pulumi.Input.mapInputValue<
            PigJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(pigJob, (value) => value.toMap()),
      'prerequisiteStepIds': prerequisiteStepIds,
      'prestoJob':
          pulumi.Input.mapInputValue<
            PrestoJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(prestoJob, (value) => value.toMap()),
      'pysparkJob':
          pulumi.Input.mapInputValue<
            PySparkJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(pysparkJob, (value) => value.toMap()),
      'scheduling':
          pulumi.Input.mapInputValue<
            JobSchedulingResponseDataprocV1beta2,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'sparkJob':
          pulumi.Input.mapInputValue<
            SparkJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(sparkJob, (value) => value.toMap()),
      'sparkRJob':
          pulumi.Input.mapInputValue<
            SparkRJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(sparkRJob, (value) => value.toMap()),
      'sparkSqlJob':
          pulumi.Input.mapInputValue<
            SparkSqlJobResponseDataprocV1beta2,
            Map<String, dynamic>
          >(sparkSqlJob, (value) => value.toMap()),
      'stepId': stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hadoopJob: pulumi.decodeObjectInput(
        map['hadoopJob'],
        HadoopJobResponseDataprocV1beta2.fromMap,
      ),
      hiveJob: pulumi.decodeObjectInput(
        map['hiveJob'],
        HiveJobResponseDataprocV1beta2.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pigJob: pulumi.decodeObjectInput(
        map['pigJob'],
        PigJobResponseDataprocV1beta2.fromMap,
      ),
      prerequisiteStepIds: pulumi.decodeInput(
        map['prerequisiteStepIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prestoJob: pulumi.decodeObjectInput(
        map['prestoJob'],
        PrestoJobResponseDataprocV1beta2.fromMap,
      ),
      pysparkJob: pulumi.decodeObjectInput(
        map['pysparkJob'],
        PySparkJobResponseDataprocV1beta2.fromMap,
      ),
      scheduling: pulumi.decodeObjectInput(
        map['scheduling'],
        JobSchedulingResponseDataprocV1beta2.fromMap,
      ),
      sparkJob: pulumi.decodeObjectInput(
        map['sparkJob'],
        SparkJobResponseDataprocV1beta2.fromMap,
      ),
      sparkRJob: pulumi.decodeObjectInput(
        map['sparkRJob'],
        SparkRJobResponseDataprocV1beta2.fromMap,
      ),
      sparkSqlJob: pulumi.decodeObjectInput(
        map['sparkSqlJob'],
        SparkSqlJobResponseDataprocV1beta2.fromMap,
      ),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
    );
  }
}
