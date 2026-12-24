// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_configuration_response.dart';
import 'agent_upgrade_response.dart';
import 'cloud_metadata_response.dart';
import 'error_detail_response.dart';
import 'identity_response.dart';
import 'license_profile_machine_instance_view_response.dart';
import 'location_data_response.dart';
import 'machine_extension_instance_view_response.dart';
import 'machine_extension_response.dart';
import 'network_profile_response.dart';
import 'osprofile_response.dart';
import 'service_statuses_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMachine.
class const GetMachineResult({
  /// Specifies the AD fully qualified display name.
  final String? adFqdn,

  /// Configurable properties that the user can set locally via the azcmagent config command, or remotely via ARM.
  final AgentConfigurationResponse? agentConfiguration,

  /// The info of the machine w.r.t Agent Upgrade
  final AgentUpgradeResponse? agentUpgrade,

  /// The hybrid machine agent full version.
  final String? agentVersion,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Public Key that the client provides to be used during initial resource onboarding
  final String? clientPublicKey,

  /// The metadata of the cloud environment (Azure/GCP/AWS/OCI...).
  final CloudMetadataResponse? cloudMetadata,

  /// Detected properties from the machine.
  final Map<String, String>? detectedProperties,

  /// Specifies the hybrid machine display name.
  final String? displayName,

  /// Specifies the DNS fully qualified display name.
  final String? dnsFqdn,

  /// Specifies the Windows domain name.
  final String? domainName,

  /// Details about the error state.
  final List<ErrorDetailResponse>? errorDetails,

  /// Machine Extensions information (deprecated field)
  final List<MachineExtensionInstanceViewResponse>? extensions,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Identity for the resource.
  final IdentityResponse? identity,

  /// Indicates which kind of Arc machine placement on-premises, such as HCI, SCVMM or VMware etc.
  final String? kind,

  /// The time of the last status change.
  final String? lastStatusChange,

  /// Specifies the License related properties for a machine.
  final LicenseProfileMachineInstanceViewResponse? licenseProfile,

  /// The geo-location where the resource lives
  final String? location,

  /// Metadata pertaining to the geographic location of the resource.
  final LocationDataResponse? locationData,

  /// Specifies the hybrid machine FQDN.
  final String? machineFqdn,

  /// Specifies whether any MS SQL instance is discovered on the machine.
  final String? mssqlDiscovered,

  /// The name of the resource
  final String? name,

  /// Information about the network the machine is on.
  final NetworkProfileResponse? networkProfile,

  /// The edition of the Operating System.
  final String? osEdition,

  /// The Operating System running on the hybrid machine.
  final String? osName,

  /// Specifies the operating system settings for the hybrid machine.
  final OSProfileResponse? osProfile,

  /// Specifies the Operating System product SKU.
  final String? osSku,

  /// The type of Operating System (windows/linux).
  final String? osType,

  /// The version of Operating System running on the hybrid machine.
  final String? osVersion,

  /// The resource id of the parent cluster (Azure HCI) this machine is assigned to, if any.
  final String? parentClusterResourceId,

  /// The resource id of the private link scope this machine is assigned to, if any.
  final String? privateLinkScopeResourceId,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The list of extensions affiliated to the machine
  final List<MachineExtensionResponse>? resources,

  /// Statuses of dependent services that are reported back to ARM.
  final ServiceStatusesResponse? serviceStatuses,

  /// The status of the hybrid machine agent.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies the hybrid machine unique ID.
  final String? vmId,

  /// Specifies the Arc Machine's unique SMBIOS ID
  final String? vmUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adFqdn': ?adFqdn,
      'agentConfiguration': ?agentConfiguration?.toMap(),
      'agentUpgrade': ?agentUpgrade?.toMap(),
      'agentVersion': ?agentVersion,
      'azureApiVersion': ?azureApiVersion,
      'clientPublicKey': ?clientPublicKey,
      'cloudMetadata': ?cloudMetadata?.toMap(),
      'detectedProperties': ?detectedProperties,
      'displayName': ?displayName,
      'dnsFqdn': ?dnsFqdn,
      'domainName': ?domainName,
      'errorDetails': ?switch (errorDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ErrorDetailResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'extensions': ?switch (extensions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MachineExtensionInstanceViewResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'lastStatusChange': ?lastStatusChange,
      'licenseProfile': ?licenseProfile?.toMap(),
      'location': ?location,
      'locationData': ?locationData?.toMap(),
      'machineFqdn': ?machineFqdn,
      'mssqlDiscovered': ?mssqlDiscovered,
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'osEdition': ?osEdition,
      'osName': ?osName,
      'osProfile': ?osProfile?.toMap(),
      'osSku': ?osSku,
      'osType': ?osType,
      'osVersion': ?osVersion,
      'parentClusterResourceId': ?parentClusterResourceId,
      'privateLinkScopeResourceId': ?privateLinkScopeResourceId,
      'provisioningState': ?provisioningState,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MachineExtensionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceStatuses': ?serviceStatuses?.toMap(),
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmId': ?vmId,
      'vmUuid': ?vmUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adFqdn: pulumi.decodeOptional(map['adFqdn'], pulumi.decodeString),
      agentConfiguration: pulumi.decodeNullableObject(
        map['agentConfiguration'],
        AgentConfigurationResponse.fromMap,
      ),
      agentUpgrade: pulumi.decodeNullableObject(
        map['agentUpgrade'],
        AgentUpgradeResponse.fromMap,
      ),
      agentVersion: pulumi.decodeOptional(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientPublicKey: pulumi.decodeOptional(
        map['clientPublicKey'],
        pulumi.decodeString,
      ),
      cloudMetadata: pulumi.decodeNullableObject(
        map['cloudMetadata'],
        CloudMetadataResponse.fromMap,
      ),
      detectedProperties: pulumi.decodeOptional(
        map['detectedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      dnsFqdn: pulumi.decodeOptional(map['dnsFqdn'], pulumi.decodeString),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      errorDetails: pulumi.decodeOptional(
        map['errorDetails'],
        (value) => pulumi.decodeObjectList(value, ErrorDetailResponse.fromMap),
      ),
      extensions: pulumi.decodeOptional(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          MachineExtensionInstanceViewResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastStatusChange: pulumi.decodeOptional(
        map['lastStatusChange'],
        pulumi.decodeString,
      ),
      licenseProfile: pulumi.decodeNullableObject(
        map['licenseProfile'],
        LicenseProfileMachineInstanceViewResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locationData: pulumi.decodeNullableObject(
        map['locationData'],
        LocationDataResponse.fromMap,
      ),
      machineFqdn: pulumi.decodeOptional(
        map['machineFqdn'],
        pulumi.decodeString,
      ),
      mssqlDiscovered: pulumi.decodeOptional(
        map['mssqlDiscovered'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      osEdition: pulumi.decodeOptional(map['osEdition'], pulumi.decodeString),
      osName: pulumi.decodeOptional(map['osName'], pulumi.decodeString),
      osProfile: pulumi.decodeNullableObject(
        map['osProfile'],
        OSProfileResponse.fromMap,
      ),
      osSku: pulumi.decodeOptional(map['osSku'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      osVersion: pulumi.decodeOptional(map['osVersion'], pulumi.decodeString),
      parentClusterResourceId: pulumi.decodeOptional(
        map['parentClusterResourceId'],
        pulumi.decodeString,
      ),
      privateLinkScopeResourceId: pulumi.decodeOptional(
        map['privateLinkScopeResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, MachineExtensionResponse.fromMap),
      ),
      serviceStatuses: pulumi.decodeNullableObject(
        map['serviceStatuses'],
        ServiceStatusesResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vmId: pulumi.decodeOptional(map['vmId'], pulumi.decodeString),
      vmUuid: pulumi.decodeOptional(map['vmUuid'], pulumi.decodeString),
    );
  }
}
