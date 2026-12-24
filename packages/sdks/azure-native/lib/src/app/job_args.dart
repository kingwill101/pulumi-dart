// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'job_configuration.dart';
import 'job_template.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_app_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_app_job_args_doc}
class const JobArgs({
  /// Container Apps Job configuration properties.
  final pulumi.Input<JobConfiguration?>? configuration,

  /// Resource ID of environment.
  final pulumi.Input<String?>? environmentId,

  /// The complex type of the extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Managed identities needed by a container app job to interact with other Azure services to not maintain any secrets or credentials in code.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Job Name
  final pulumi.Input<String?>? jobName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Container Apps job definition.
  final pulumi.Input<JobTemplate?>? template,

  /// Workload profile name to pin for container apps job execution.
  final pulumi.Input<String?>? workloadProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            JobConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'environmentId': ?environmentId,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'jobName': ?jobName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'workloadProfileName': ?workloadProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        JobConfiguration.fromMap,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        JobTemplate.fromMap,
      ),
      workloadProfileName: pulumi.decodeOptionalInput(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
