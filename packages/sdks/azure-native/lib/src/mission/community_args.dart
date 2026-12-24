// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approval_settings.dart';
import 'governed_service_item.dart';
import 'maintenance_mode_configuration_model.dart';
import 'managed_service_identity.dart';
import 'role_assignment_item.dart';

/// {@template pulumi_mission_community_args_doc}
/// The set of arguments for Community.
/// {@endtemplate}
/// {@macro pulumi_mission_community_args_doc}
class CommunityArgs {
  /// Address Space.
  final pulumi.Input<String?>? addressSpace;

  /// Approval requirements for various actions on the community's resources.
  final pulumi.Input<ApprovalSettings?>? approvalSettings;

  /// The name of the communityResource Resource
  final pulumi.Input<String?>? communityName;

  /// Community role assignments
  final pulumi.Input<List<RoleAssignmentItem>?>? communityRoleAssignments;

  /// DNS Servers.
  final pulumi.Input<List<String>?>? dnsServers;

  /// SKU of the community's Azure Firewall (Basic, Standard, Premium). Standard is the default
  final pulumi.Input<dynamic>? firewallSku;

  /// List of services governed by a community.
  final pulumi.Input<List<GovernedServiceItem>?>? governedServiceList;

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Maintenance Mode configuration.
  final pulumi.Input<MaintenanceModeConfigurationModel?>?
  maintenanceModeConfiguration;

  /// Policy override setting for the community. Specifies whether to apply enclave-specific policies or disable policy enforcement.
  final pulumi.Input<dynamic>? policyOverride;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [CommunityArgs].
  /// [addressSpace] Address Space.
  /// [approvalSettings] Approval requirements for various actions on the community's resources.
  /// [communityName] The name of the communityResource Resource
  /// [communityRoleAssignments] Community role assignments
  /// [dnsServers] DNS Servers.
  /// [firewallSku] SKU of the community's Azure Firewall (Basic, Standard, Premium). Standard is the default
  /// [governedServiceList] List of services governed by a community.
  /// [identity] The managed service identities assigned to this resource.
  /// [location] The geo-location where the resource lives
  /// [maintenanceModeConfiguration] Maintenance Mode configuration.
  /// [policyOverride] Policy override setting for the community. Specifies whether to apply enclave-specific policies or disable policy enforcement.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  new({
    this.addressSpace,
    this.approvalSettings,
    this.communityName,
    this.communityRoleAssignments,
    this.dnsServers,
    pulumi.Input<dynamic>? firewallSku,
    this.governedServiceList,
    this.identity,
    this.location,
    this.maintenanceModeConfiguration,
    this.policyOverride,
    required this.resourceGroupName,
    this.tags,
  }) : firewallSku = firewallSku ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': ?addressSpace,
      'approvalSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ApprovalSettings,
            Map<String, dynamic>
          >(approvalSettings, (value) => value.toMap()),
      'communityName': ?communityName,
      'communityRoleAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoleAssignmentItem>,
            List<Map<String, dynamic>>
          >(
            communityRoleAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  RoleAssignmentItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsServers': ?dnsServers,
      'firewallSku': ?firewallSku,
      'governedServiceList':
          ?pulumi.Input.mapOptionalInputValue<
            List<GovernedServiceItem>,
            List<Map<String, dynamic>>
          >(
            governedServiceList,
            (value) =>
                pulumi.Input.encodeList<
                  GovernedServiceItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maintenanceModeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceModeConfigurationModel,
            Map<String, dynamic>
          >(maintenanceModeConfiguration, (value) => value.toMap()),
      'policyOverride': ?policyOverride,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeOptionalInput(
        map['addressSpace'],
        pulumi.decodeString,
      ),
      approvalSettings: pulumi.decodeOptionalObjectInput(
        map['approvalSettings'],
        ApprovalSettings.fromMap,
      ),
      communityName: pulumi.decodeOptionalInput(
        map['communityName'],
        pulumi.decodeString,
      ),
      communityRoleAssignments: pulumi.decodeOptionalInput(
        map['communityRoleAssignments'],
        (value) => pulumi.decodeObjectList(value, RoleAssignmentItem.fromMap),
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      firewallSku: pulumi.decodeOptionalInput(
        map['firewallSku'],
        (value) => value,
      ),
      governedServiceList: pulumi.decodeOptionalInput(
        map['governedServiceList'],
        (value) => pulumi.decodeObjectList(value, GovernedServiceItem.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceModeConfiguration: pulumi.decodeOptionalObjectInput(
        map['maintenanceModeConfiguration'],
        MaintenanceModeConfigurationModel.fromMap,
      ),
      policyOverride: pulumi.decodeOptionalInput(
        map['policyOverride'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
