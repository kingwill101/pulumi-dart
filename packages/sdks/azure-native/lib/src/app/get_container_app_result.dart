// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_response.dart';
import 'container_app_response_patching_configuration.dart';
import 'extended_location_response.dart';
import 'managed_service_identity_response.dart';
import 'system_data_response.dart';
import 'template_response.dart';

/// Result data returned by getContainerApp.
class const GetContainerAppResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Non versioned Container App configuration properties.
  final ConfigurationResponse? configuration,

  /// Id used to verify domain name ownership
  final String? customDomainVerificationId,

  /// Any errors that occurred during deployment
  final String? deploymentErrors,

  /// Resource ID of environment.
  final String? environmentId,

  /// The endpoint of the eventstream of the container app.
  final String? eventStreamEndpoint,

  /// The complex type of the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// managed identities for the Container App to interact with other Azure services without maintaining any secrets or credentials in code.
  final ManagedServiceIdentityResponse? identity,

  /// Metadata used to render different experiences for resources of the same type; e.g. WorkflowApp is a kind of Microsoft.App/ContainerApps type. If supported, the resource provider must validate and persist this value.
  final String? kind,

  /// Name of the latest ready revision of the Container App.
  final String? latestReadyRevisionName,

  /// Fully Qualified Domain Name of the latest revision of the Container App.
  final String? latestRevisionFqdn,

  /// Name of the latest revision of the Container App.
  final String? latestRevisionName,

  /// The geo-location where the resource lives
  final String? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final String? managedBy,

  /// Deprecated. Resource ID of the Container App's environment.
  final String? managedEnvironmentId,

  /// The name of the resource
  final String? name,

  /// Outbound IP Addresses for container app.
  final List<String>? outboundIpAddresses,

  /// Container App auto patch configuration.
  final ContainerAppResponsePatchingConfiguration? patchingConfiguration,

  /// Provisioning state of the Container App.
  final String? provisioningState,

  /// Running status of the Container App.
  final String? runningStatus,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Container App versioned application definition.
  final TemplateResponse? template,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Workload profile name to pin for container app execution.
  final String? workloadProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configuration': ?configuration?.toMap(),
      'customDomainVerificationId': ?customDomainVerificationId,
      'deploymentErrors': ?deploymentErrors,
      'environmentId': ?environmentId,
      'eventStreamEndpoint': ?eventStreamEndpoint,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'latestReadyRevisionName': ?latestReadyRevisionName,
      'latestRevisionFqdn': ?latestRevisionFqdn,
      'latestRevisionName': ?latestRevisionName,
      'location': ?location,
      'managedBy': ?managedBy,
      'managedEnvironmentId': ?managedEnvironmentId,
      'name': ?name,
      'outboundIpAddresses': ?outboundIpAddresses,
      'patchingConfiguration': ?patchingConfiguration?.toMap(),
      'provisioningState': ?provisioningState,
      'runningStatus': ?runningStatus,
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
        ConfigurationResponse.fromMap,
      ),
      customDomainVerificationId: pulumi.decodeOptional(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      deploymentErrors: pulumi.decodeOptional(
        map['deploymentErrors'],
        pulumi.decodeString,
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
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      latestReadyRevisionName: pulumi.decodeOptional(
        map['latestReadyRevisionName'],
        pulumi.decodeString,
      ),
      latestRevisionFqdn: pulumi.decodeOptional(
        map['latestRevisionFqdn'],
        pulumi.decodeString,
      ),
      latestRevisionName: pulumi.decodeOptional(
        map['latestRevisionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      managedEnvironmentId: pulumi.decodeOptional(
        map['managedEnvironmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundIpAddresses: pulumi.decodeOptional(
        map['outboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      patchingConfiguration: pulumi.decodeNullableObject(
        map['patchingConfiguration'],
        ContainerAppResponsePatchingConfiguration.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runningStatus: pulumi.decodeOptional(
        map['runningStatus'],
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
        TemplateResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workloadProfileName: pulumi.decodeOptional(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
