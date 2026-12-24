// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_properties.dart';

/// {@template pulumi_scheduler_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_scheduler_job_args_doc}
class const JobArgs({
  /// The job collection name.
  required final pulumi.Input<String> jobCollectionName,

  /// The job name.
  final pulumi.Input<String?>? jobName,

  /// Gets or sets the job properties.
  final pulumi.Input<JobProperties?>? properties,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobCollectionName': jobCollectionName,
      'jobName': ?jobName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            JobProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobCollectionName: pulumi.decodeInput(
        map['jobCollectionName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        JobProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
