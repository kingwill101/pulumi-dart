// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enclave_address_spaces_model_response.dart';
import 'enclave_default_settings_model_response.dart';
import 'enclave_virtual_network_model_response.dart';
import 'governed_service_item_response.dart';
import 'maintenance_mode_configuration_model_response.dart';
import 'managed_on_behalf_of_configuration_response.dart';
import 'managed_service_identity_response.dart';
import 'role_assignment_item_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVirtualEnclave.
class GetVirtualEnclaveResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Deploy Bastion service (True or False).
  final bool? bastionEnabled;

  /// Community Resource Id.
  final String? communityResourceId;

  /// Enclave Address Spaces
  final EnclaveAddressSpacesModelResponse? enclaveAddressSpaces;

  /// Enclave default settings.
  final EnclaveDefaultSettingsModelResponse? enclaveDefaultSettings;

  /// Enclave role assignments
  final List<RoleAssignmentItemResponse>? enclaveRoleAssignments;

  /// Virtual Network.
  final EnclaveVirtualNetworkModelResponse? enclaveVirtualNetwork;

  /// Enclave specific policies
  final List<GovernedServiceItemResponse>? governedServiceList;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity;

  /// The geo-location where the resource lives
  final String? location;

  /// Maintenance Mode configuration.
  final MaintenanceModeConfigurationModelResponse? maintenanceModeConfiguration;

  /// Managed On Behalf Of Configuration.
  final ManagedOnBehalfOfConfigurationResponse? managedOnBehalfOfConfiguration;

  /// Managed resource group name.
  final String? managedResourceGroupName;

  /// The name of the resource
  final String? name;

  /// Provisioning State.
  final String? provisioningState;

  /// List of resource ids created by Virtual Enclave.
  final List<String>? resourceCollection;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Workload role assignments
  final List<RoleAssignmentItemResponse>? workloadRoleAssignments;

  /// Creates a new [GetVirtualEnclaveResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [bastionEnabled] Deploy Bastion service (True or False).
  /// [communityResourceId] Community Resource Id.
  /// [enclaveAddressSpaces] Enclave Address Spaces
  /// [enclaveDefaultSettings] Enclave default settings.
  /// [enclaveRoleAssignments] Enclave role assignments
  /// [enclaveVirtualNetwork] Virtual Network.
  /// [governedServiceList] Enclave specific policies
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [identity] The managed service identities assigned to this resource.
  /// [location] The geo-location where the resource lives
  /// [maintenanceModeConfiguration] Maintenance Mode configuration.
  /// [managedOnBehalfOfConfiguration] Managed On Behalf Of Configuration.
  /// [managedResourceGroupName] Managed resource group name.
  /// [name] The name of the resource
  /// [provisioningState] Provisioning State.
  /// [resourceCollection] List of resource ids created by Virtual Enclave.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [workloadRoleAssignments] Workload role assignments
  new({
    this.azureApiVersion,
    bool? bastionEnabled,
    this.communityResourceId,
    this.enclaveAddressSpaces,
    this.enclaveDefaultSettings,
    this.enclaveRoleAssignments,
    this.enclaveVirtualNetwork,
    this.governedServiceList,
    this.id,
    this.identity,
    this.location,
    this.maintenanceModeConfiguration,
    this.managedOnBehalfOfConfiguration,
    this.managedResourceGroupName,
    this.name,
    this.provisioningState,
    this.resourceCollection,
    this.systemData,
    this.tags,
    this.type,
    this.workloadRoleAssignments,
  }) : bastionEnabled = bastionEnabled ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'bastionEnabled': ?bastionEnabled,
      'communityResourceId': ?communityResourceId,
      'enclaveAddressSpaces': ?enclaveAddressSpaces?.toMap(),
      'enclaveDefaultSettings': ?enclaveDefaultSettings?.toMap(),
      'enclaveRoleAssignments': ?switch (enclaveRoleAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RoleAssignmentItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enclaveVirtualNetwork': ?enclaveVirtualNetwork?.toMap(),
      'governedServiceList': ?switch (governedServiceList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GovernedServiceItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'maintenanceModeConfiguration': ?maintenanceModeConfiguration?.toMap(),
      'managedOnBehalfOfConfiguration': ?managedOnBehalfOfConfiguration
          ?.toMap(),
      'managedResourceGroupName': ?managedResourceGroupName,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceCollection': ?resourceCollection,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'workloadRoleAssignments': ?switch (workloadRoleAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RoleAssignmentItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bastionEnabled: pulumi.decodeOptional(
        map['bastionEnabled'],
        pulumi.decodeBool,
      ),
      communityResourceId: pulumi.decodeOptional(
        map['communityResourceId'],
        pulumi.decodeString,
      ),
      enclaveAddressSpaces: pulumi.decodeNullableObject(
        map['enclaveAddressSpaces'],
        EnclaveAddressSpacesModelResponse.fromMap,
      ),
      enclaveDefaultSettings: pulumi.decodeNullableObject(
        map['enclaveDefaultSettings'],
        EnclaveDefaultSettingsModelResponse.fromMap,
      ),
      enclaveRoleAssignments: pulumi.decodeOptional(
        map['enclaveRoleAssignments'],
        (value) =>
            pulumi.decodeObjectList(value, RoleAssignmentItemResponse.fromMap),
      ),
      enclaveVirtualNetwork: pulumi.decodeNullableObject(
        map['enclaveVirtualNetwork'],
        EnclaveVirtualNetworkModelResponse.fromMap,
      ),
      governedServiceList: pulumi.decodeOptional(
        map['governedServiceList'],
        (value) =>
            pulumi.decodeObjectList(value, GovernedServiceItemResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceModeConfiguration: pulumi.decodeNullableObject(
        map['maintenanceModeConfiguration'],
        MaintenanceModeConfigurationModelResponse.fromMap,
      ),
      managedOnBehalfOfConfiguration: pulumi.decodeNullableObject(
        map['managedOnBehalfOfConfiguration'],
        ManagedOnBehalfOfConfigurationResponse.fromMap,
      ),
      managedResourceGroupName: pulumi.decodeOptional(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceCollection: pulumi.decodeOptional(
        map['resourceCollection'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workloadRoleAssignments: pulumi.decodeOptional(
        map['workloadRoleAssignments'],
        (value) =>
            pulumi.decodeObjectList(value, RoleAssignmentItemResponse.fromMap),
      ),
    );
  }
}
