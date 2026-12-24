// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_details.dart';

/// {@template pulumi_importexport_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_importexport_job_args_doc}
class const JobArgs({
  /// The name of the import/export job.
  final pulumi.Input<String?>? jobName,

  /// Specifies the supported Azure location where the job should be created
  final pulumi.Input<String?>? location,

  /// Specifies the job properties
  final pulumi.Input<JobDetails?>? properties,

  /// The resource group name uniquely identifies the resource group within the user subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the tags that will be assigned to the job.
  final pulumi.Input<dynamic>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobName': ?jobName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<JobDetails, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        JobDetails.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(map['tags'], (value) => value),
    );
  }
}
