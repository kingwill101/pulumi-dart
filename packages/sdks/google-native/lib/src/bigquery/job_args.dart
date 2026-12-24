// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_configuration.dart';
import 'job_reference.dart';

/// {@template pulumi_bigquery_v2_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_bigquery_v2_job_args_doc}
class const JobArgs({
  /// [Required] Describes the job configuration.
  final pulumi.Input<JobConfiguration?>? configuration,

  /// [Optional] Reference describing the unique-per-user name of the job.
  final pulumi.Input<JobReference?>? jobReference,
  final pulumi.Input<String?>? project,
  final pulumi.Input<dynamic>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            JobConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'jobReference':
          ?pulumi.Input.mapOptionalInputValue<
            JobReference,
            Map<String, dynamic>
          >(jobReference, (value) => value.toMap()),
      'project': ?project,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        JobConfiguration.fromMap,
      ),
      jobReference: pulumi.decodeOptionalObjectInput(
        map['jobReference'],
        JobReference.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
    );
  }
}
