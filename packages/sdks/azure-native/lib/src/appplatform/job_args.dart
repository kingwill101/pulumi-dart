// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_resource_properties.dart';

/// {@template pulumi_appplatform_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_appplatform_job_args_doc}
class const JobArgs({
  /// The name of the Job resource.
  final pulumi.Input<String?>? jobName,

  /// Properties of the Job resource
  final pulumi.Input<JobResourceProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobName': ?jobName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            JobResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        JobResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
