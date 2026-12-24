// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'job_configuration_response.dart';
import 'job_template_response.dart';
import 'managed_service_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Container Apps Job configuration properties.
  final JobConfigurationResponse? configuration,

  /// Resource ID of environment.
  final String? environmentId,

  /// The endpoint of the eventstream of the container apps job.
  final String? eventStreamEndpoint,

  /// The complex type of the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed identities needed by a container app job to interact with other Azure services to not maintain any secrets or credentials in code.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Outbound IP Addresses of a container apps job.
  final List<String>? outboundIpAddresses,

  /// Provisioning state of the Container Apps Job.
  final String? provisioningState,

  /// Current running state of the job
  final String? runningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Container Apps job definition.
  final JobTemplateResponse? template,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Workload profile name to pin for container apps job execution.
  final String? workloadProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configuration': ?configuration?.toMap(),
      'environmentId': ?environmentId,
      'eventStreamEndpoint': ?eventStreamEndpoint,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'outboundIpAddresses': ?outboundIpAddresses,
      'provisioningState': ?provisioningState,
      'runningState': ?runningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'template': ?template?.toMap(),
      'type': ?type,
      'workloadProfileName': ?workloadProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        JobConfigurationResponse.fromMap,
      ),
      environmentId: pulumi.decodeOptional(
        map['environmentId'],
        pulumi.decodeString,
      ),
      eventStreamEndpoint: pulumi.decodeOptional(
        map['eventStreamEndpoint'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundIpAddresses: pulumi.decodeOptional(
        map['outboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runningState: pulumi.decodeOptional(
        map['runningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeNullableObject(
        map['template'],
        JobTemplateResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workloadProfileName: pulumi.decodeOptional(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
