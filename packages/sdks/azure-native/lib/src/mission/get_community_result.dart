// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approval_settings_response.dart';
import 'governed_service_item_response.dart';
import 'maintenance_mode_configuration_model_response.dart';
import 'managed_on_behalf_of_configuration_response.dart';
import 'managed_service_identity_response.dart';
import 'role_assignment_item_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCommunity.
class GetCommunityResult {
  /// Address Space.
  final String? addressSpace;

  /// Approval requirements for various actions on the community's resources.
  final ApprovalSettingsResponse? approvalSettings;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Community role assignments
  final List<RoleAssignmentItemResponse>? communityRoleAssignments;

  /// DNS Servers.
  final List<String>? dnsServers;

  /// SKU of the community's Azure Firewall (Basic, Standard, Premium). Standard is the default
  final String? firewallSku;

  /// List of services governed by a community.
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

  /// Policy override setting for the community. Specifies whether to apply enclave-specific policies or disable policy enforcement.
  final String? policyOverride;

  /// Provisioning State.
  final String? provisioningState;

  /// List of resource ids created by communities.
  final List<String>? resourceCollection;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetCommunityResult].
  /// [addressSpace] Address Space.
  /// [approvalSettings] Approval requirements for various actions on the community's resources.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [communityRoleAssignments] Community role assignments
  /// [dnsServers] DNS Servers.
  /// [firewallSku] SKU of the community's Azure Firewall (Basic, Standard, Premium). Standard is the default
  /// [governedServiceList] List of services governed by a community.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [identity] The managed service identities assigned to this resource.
  /// [location] The geo-location where the resource lives
  /// [maintenanceModeConfiguration] Maintenance Mode configuration.
  /// [managedOnBehalfOfConfiguration] Managed On Behalf Of Configuration.
  /// [managedResourceGroupName] Managed resource group name.
  /// [name] The name of the resource
  /// [policyOverride] Policy override setting for the community. Specifies whether to apply enclave-specific policies or disable policy enforcement.
  /// [provisioningState] Provisioning State.
  /// [resourceCollection] List of resource ids created by communities.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.addressSpace,
    this.approvalSettings,
    this.azureApiVersion,
    this.communityRoleAssignments,
    this.dnsServers,
    String? firewallSku,
    this.governedServiceList,
    this.id,
    this.identity,
    this.location,
    this.maintenanceModeConfiguration,
    this.managedOnBehalfOfConfiguration,
    this.managedResourceGroupName,
    this.name,
    this.policyOverride,
    this.provisioningState,
    this.resourceCollection,
    this.systemData,
    this.tags,
    this.type,
  }) : firewallSku = firewallSku ?? 'Standard';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': ?addressSpace,
      'approvalSettings': ?approvalSettings?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'communityRoleAssignments': ?switch (communityRoleAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RoleAssignmentItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dnsServers': ?dnsServers,
      'firewallSku': ?firewallSku,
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
      'policyOverride': ?policyOverride,
      'provisioningState': ?provisioningState,
      'resourceCollection': ?resourceCollection,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeOptional(
        map['addressSpace'],
        pulumi.decodeString,
      ),
      approvalSettings: pulumi.decodeNullableObject(
        map['approvalSettings'],
        ApprovalSettingsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      communityRoleAssignments: pulumi.decodeOptional(
        map['communityRoleAssignments'],
        (value) =>
            pulumi.decodeObjectList(value, RoleAssignmentItemResponse.fromMap),
      ),
      dnsServers: pulumi.decodeOptional(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      firewallSku: pulumi.decodeOptional(
        map['firewallSku'],
        pulumi.decodeString,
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
      policyOverride: pulumi.decodeOptional(
        map['policyOverride'],
        pulumi.decodeString,
      ),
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
    );
  }
}
