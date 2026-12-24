// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_copy.dart';
import 'job_extract.dart';
import 'job_load.dart';
import 'job_query.dart';

/// {@template pulumi_bigquery_job_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_bigquery_job_job_args_doc}
class const JobArgs({
  /// Copies a table.
  /// Structure is documented below.
  final pulumi.Input<JobCopy?>? copy,

  /// Configures an extract job.
  /// Structure is documented below.
  final pulumi.Input<JobExtract?>? extract,

  /// The ID of the job. The ID must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), or dashes (-). The maximum length is 1,024 characters.
  required final pulumi.Input<String> jobId,

  /// Job timeout in milliseconds. If this time limit is exceeded, BigQuery may attempt to terminate the job.
  final pulumi.Input<String?>? jobTimeoutMs,

  /// The labels associated with this job. You can use these to organize and group your jobs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configures a load job.
  /// Structure is documented below.
  final pulumi.Input<JobLoad?>? load,

  /// The geographic location of the job. The default value is US.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Configures a query job.
  /// Structure is documented below.
  final pulumi.Input<JobQuery?>? query,

  /// (Optional, Beta)
  /// The reservation that job would use. User can specify a reservation to execute the job. If this field is not set, reservation is determined based on the rules defined by the reservation assignments.
  /// The expected format is `projects/{project}/locations/{location}/reservations/{reservation}`.
  final pulumi.Input<String?>? reservation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copy':
          ?pulumi.Input.mapOptionalInputValue<JobCopy, Map<String, dynamic>>(
            copy,
            (value) => value.toMap(),
          ),
      'extract':
          ?pulumi.Input.mapOptionalInputValue<JobExtract, Map<String, dynamic>>(
            extract,
            (value) => value.toMap(),
          ),
      'jobId': jobId,
      'jobTimeoutMs': ?jobTimeoutMs,
      'labels': ?labels,
      'load':
          ?pulumi.Input.mapOptionalInputValue<JobLoad, Map<String, dynamic>>(
            load,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'project': ?project,
      'query':
          ?pulumi.Input.mapOptionalInputValue<JobQuery, Map<String, dynamic>>(
            query,
            (value) => value.toMap(),
          ),
      'reservation': ?reservation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copy: pulumi.decodeOptionalObjectInput(map['copy'], JobCopy.fromMap),
      extract: pulumi.decodeOptionalObjectInput(
        map['extract'],
        JobExtract.fromMap,
      ),
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      jobTimeoutMs: pulumi.decodeOptionalInput(
        map['jobTimeoutMs'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      load: pulumi.decodeOptionalObjectInput(map['load'], JobLoad.fromMap),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      query: pulumi.decodeOptionalObjectInput(map['query'], JobQuery.fromMap),
      reservation: pulumi.decodeOptionalInput(
        map['reservation'],
        pulumi.decodeString,
      ),
    );
  }
}
