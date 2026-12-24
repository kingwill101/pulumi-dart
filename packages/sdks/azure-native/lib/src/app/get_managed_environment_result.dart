// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_insights_configuration_response.dart';
import 'app_logs_configuration_response.dart';
import 'custom_domain_configuration_response.dart';
import 'dapr_configuration_response.dart';
import 'disk_encryption_configuration_response.dart';
import 'ingress_configuration_response.dart';
import 'keda_configuration_response.dart';
import 'managed_environment_response_peer_authentication.dart';
import 'managed_environment_response_peer_traffic_configuration.dart';
import 'managed_service_identity_response.dart';
import 'open_telemetry_configuration_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';
import 'vnet_configuration_response.dart';
import 'workload_profile_response.dart';

/// Result data returned by getManagedEnvironment.
class const GetManagedEnvironmentResult({
  /// Environment level Application Insights configuration
  final AppInsightsConfigurationResponse? appInsightsConfiguration,

  /// Cluster configuration which enables the log daemon to export app logs to configured destination
  final AppLogsConfigurationResponse? appLogsConfiguration,

  /// The list of availability zones to use for managed environment
  final List<String>? availabilityZones,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Custom domain configuration for the environment
  final CustomDomainConfigurationResponse? customDomainConfiguration,

  /// Application Insights connection string used by Dapr to export Service to Service communication telemetry
  final String? daprAIConnectionString,

  /// Azure Monitor instrumentation key used by Dapr to export Service to Service communication telemetry
  final String? daprAIInstrumentationKey,

  /// The configuration of Dapr component.
  final DaprConfigurationResponse? daprConfiguration,

  /// Default Domain Name for the cluster
  final String? defaultDomain,

  /// Any errors that occurred during deployment or deployment validation
  final String? deploymentErrors,

  /// Disk encryption configuration for the Managed Environment.
  final DiskEncryptionConfigurationResponse? diskEncryptionConfiguration,

  /// The endpoint of the eventstream of the Environment.
  final String? eventStreamEndpoint,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed identities for the Managed Environment to interact with other Azure services without maintaining any secrets or credentials in code.
  final ManagedServiceIdentityResponse? identity,

  /// Name of the platform-managed resource group created for the Managed Environment to host infrastructure resources. If a subnet ID is provided, this resource group will be created in the same subscription as the subnet.
  final String? infrastructureResourceGroup,

  /// Ingress configuration for the Managed Environment.
  final IngressConfigurationResponse? ingressConfiguration,

  /// The configuration of Keda component.
  final KedaConfigurationResponse? kedaConfiguration,

  /// Kind of the Environment.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Environment Open Telemetry configuration
  final OpenTelemetryConfigurationResponse? openTelemetryConfiguration,

  /// Peer authentication settings for the Managed Environment
  final ManagedEnvironmentResponsePeerAuthentication? peerAuthentication,

  /// Peer traffic settings for the Managed Environment
  final ManagedEnvironmentResponsePeerTrafficConfiguration?
  peerTrafficConfiguration,

  /// Private endpoint connections to the resource.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Private Link Default Domain Name for the environment
  final String? privateLinkDefaultDomain,

  /// Provisioning state of the Environment.
  final String? provisioningState,

  /// Property to allow or block all public traffic. Allowed Values: 'Enabled', 'Disabled'.
  final String? publicNetworkAccess,

  /// Static IP of the Environment
  final String? staticIp,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Vnet configuration for the environment
  final VnetConfigurationResponse? vnetConfiguration,

  /// Workload profiles configured for the Managed Environment.
  final List<WorkloadProfileResponse>? workloadProfiles,

  /// Whether or not this Managed Environment is zone-redundant.
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInsightsConfiguration': ?appInsightsConfiguration?.toMap(),
      'appLogsConfiguration': ?appLogsConfiguration?.toMap(),
      'availabilityZones': ?availabilityZones,
      'azureApiVersion': ?azureApiVersion,
      'customDomainConfiguration': ?customDomainConfiguration?.toMap(),
      'daprAIConnectionString': ?daprAIConnectionString,
      'daprAIInstrumentationKey': ?daprAIInstrumentationKey,
      'daprConfiguration': ?daprConfiguration?.toMap(),
      'defaultDomain': ?defaultDomain,
      'deploymentErrors': ?deploymentErrors,
      'diskEncryptionConfiguration': ?diskEncryptionConfiguration?.toMap(),
      'eventStreamEndpoint': ?eventStreamEndpoint,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'infrastructureResourceGroup': ?infrastructureResourceGroup,
      'ingressConfiguration': ?ingressConfiguration?.toMap(),
      'kedaConfiguration': ?kedaConfiguration?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'openTelemetryConfiguration': ?openTelemetryConfiguration?.toMap(),
      'peerAuthentication': ?peerAuthentication?.toMap(),
      'peerTrafficConfiguration': ?peerTrafficConfiguration?.toMap(),
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateLinkDefaultDomain': ?privateLinkDefaultDomain,
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'staticIp': ?staticIp,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vnetConfiguration': ?vnetConfiguration?.toMap(),
      'workloadProfiles': ?switch (workloadProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            WorkloadProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInsightsConfiguration: pulumi.decodeNullableObject(
        map['appInsightsConfiguration'],
        AppInsightsConfigurationResponse.fromMap,
      ),
      appLogsConfiguration: pulumi.decodeNullableObject(
        map['appLogsConfiguration'],
        AppLogsConfigurationResponse.fromMap,
      ),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customDomainConfiguration: pulumi.decodeNullableObject(
        map['customDomainConfiguration'],
        CustomDomainConfigurationResponse.fromMap,
      ),
      daprAIConnectionString: pulumi.decodeOptional(
        map['daprAIConnectionString'],
        pulumi.decodeString,
      ),
      daprAIInstrumentationKey: pulumi.decodeOptional(
        map['daprAIInstrumentationKey'],
        pulumi.decodeString,
      ),
      daprConfiguration: pulumi.decodeNullableObject(
        map['daprConfiguration'],
        DaprConfigurationResponse.fromMap,
      ),
      defaultDomain: pulumi.decodeOptional(
        map['defaultDomain'],
        pulumi.decodeString,
      ),
      deploymentErrors: pulumi.decodeOptional(
        map['deploymentErrors'],
        pulumi.decodeString,
      ),
      diskEncryptionConfiguration: pulumi.decodeNullableObject(
        map['diskEncryptionConfiguration'],
        DiskEncryptionConfigurationResponse.fromMap,
      ),
      eventStreamEndpoint: pulumi.decodeOptional(
        map['eventStreamEndpoint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      infrastructureResourceGroup: pulumi.decodeOptional(
        map['infrastructureResourceGroup'],
        pulumi.decodeString,
      ),
      ingressConfiguration: pulumi.decodeNullableObject(
        map['ingressConfiguration'],
        IngressConfigurationResponse.fromMap,
      ),
      kedaConfiguration: pulumi.decodeNullableObject(
        map['kedaConfiguration'],
        KedaConfigurationResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      openTelemetryConfiguration: pulumi.decodeNullableObject(
        map['openTelemetryConfiguration'],
        OpenTelemetryConfigurationResponse.fromMap,
      ),
      peerAuthentication: pulumi.decodeNullableObject(
        map['peerAuthentication'],
        ManagedEnvironmentResponsePeerAuthentication.fromMap,
      ),
      peerTrafficConfiguration: pulumi.decodeNullableObject(
        map['peerTrafficConfiguration'],
        ManagedEnvironmentResponsePeerTrafficConfiguration.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      privateLinkDefaultDomain: pulumi.decodeOptional(
        map['privateLinkDefaultDomain'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      staticIp: pulumi.decodeOptional(map['staticIp'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vnetConfiguration: pulumi.decodeNullableObject(
        map['vnetConfiguration'],
        VnetConfigurationResponse.fromMap,
      ),
      workloadProfiles: pulumi.decodeOptional(
        map['workloadProfiles'],
        (value) =>
            pulumi.decodeObjectList(value, WorkloadProfileResponse.fromMap),
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
