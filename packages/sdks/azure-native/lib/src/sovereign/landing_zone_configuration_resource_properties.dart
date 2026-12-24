// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_naming_convention.dart';
import 'decommissioned_management_group_properties.dart';
import 'landing_zone_management_group_properties.dart';
import 'managed_identity_properties.dart';
import 'management_group_properties.dart';
import 'platform_management_group_properties.dart';
import 'sandbox_management_group_properties.dart';
import 'tags.dart';

/// The properties of landing zone configuration resource type.
class const LandingZoneConfigurationResourceProperties({
  /// Parameter used to deploy a Bastion: Select 'Yes' to enable deployment, 'No' to skip it, or 'Existing' to reuse an existing Bastion.
  required final pulumi.Input<dynamic> azureBastionCreationOption,

  /// The Bastion subnet address. Specify the address using IPv4 CIDR notation.
  final pulumi.Input<String?>? azureBastionSubnetCidrBlock,

  /// The custom naming convention applied to specific resource types for this landing zone configuration, which overrides the default naming convention for those resource types. Example - 'customNamingConvention': [{'resourceType': 'azureFirewalls', 'formula': '{DeploymentPrefix}-afwl-{DeploymentSuffix}'}]
  final pulumi.Input<List<CustomNamingConvention>?>? customNamingConvention,

  /// Parameter used to deploy a DDoS protection plan: Select 'Yes' to enable deployment, 'No' to skip it, or 'Existing' to reuse an existing DDoS protection plan.
  required final pulumi.Input<dynamic> ddosProtectionCreationOption,

  /// The assigned policies of the 'Decommissioned' management group and indicator to create it or not.
  final pulumi.Input<DecommissionedManagementGroupProperties?>?
  decommissionedMgMetadata,

  /// The resource ID of the Bastion when reusing an existing one.
  final pulumi.Input<String?>? existingAzureBastionId,

  /// The resource ID of the DDoS protection plan when reusing an existing one.
  final pulumi.Input<String?>? existingDdosProtectionId,

  /// The resource ID of the log analytics workspace when reusing an existing one.
  final pulumi.Input<String?>? existingLogAnalyticsWorkspaceId,

  /// Parameter used for deploying a Firewall: Select 'No' to skip deployment, 'Standard' to deploy the Standard SKU, or 'Premium' to deploy the Premium SKU.
  required final pulumi.Input<dynamic> firewallCreationOption,

  /// The Firewall subnet address used for deploying a firewall. Specify the Firewall subnet using IPv4 CIDR notation.
  final pulumi.Input<String?>? firewallSubnetCidrBlock,

  /// The gateway subnet address used for deploying a virtual network. Specify the subnet using IPv4 CIDR notation.
  required final pulumi.Input<String> gatewaySubnetCidrBlock,

  /// The Virtual Network address. Specify the address using IPv4 CIDR notation.
  required final pulumi.Input<String> hubNetworkCidrBlock,

  /// The child management groups of 'Landing Zones' management group and their assigned policies.
  final pulumi.Input<List<LandingZoneManagementGroupProperties>?>?
  landingZonesMgChildren,

  /// The assigned policies of the 'Landing Zones' management group.
  final pulumi.Input<ManagementGroupProperties?>? landingZonesMgMetadata,

  /// Parameter used to deploy a log analytics workspace: Select 'Yes' to enable deployment, 'No' to skip it, or 'Existing' to reuse an existing log analytics workspace.
  required final pulumi.Input<dynamic> logAnalyticsWorkspaceCreationOption,

  /// Parameter to define the retention period for logs, in days. The minimum duration is 30 days and the maximum is 730 days.
  required final pulumi.Input<double> logRetentionInDays,

  /// The managed identity to be assigned to this landing zone configuration.
  required final pulumi.Input<ManagedIdentityProperties> managedIdentity,

  /// The default naming convention applied to all resources for this landing zone configuration. Example - {DeploymentPrefix}-Contoso-{ResourceTypeAbbreviation}{DeploymentSuffix}-{Environment}-testing
  final pulumi.Input<String?>? namingConventionFormula,

  /// The assigned policies of the 'Connectivity' management group under 'Platform' management group.
  final pulumi.Input<ManagementGroupProperties?>?
  platformConnectivityMgMetadata,

  /// The assigned policies of the 'Identity' management group under 'Platform' management group.
  final pulumi.Input<ManagementGroupProperties?>? platformIdentityMgMetadata,

  /// The assigned policies of the 'Management' management group under 'Platform' management group.
  final pulumi.Input<ManagementGroupProperties?>? platformManagementMgMetadata,

  /// The names of the 'Platform' child management groups and their assigned policies, excluding the default ones: 'Connectivity', 'Identity', and 'Management'
  final pulumi.Input<List<PlatformManagementGroupProperties>?>?
  platformMgChildren,

  /// The assigned policies of the 'Platform' management group.
  final pulumi.Input<ManagementGroupProperties?>? platformMgMetadata,

  /// The assigned policies of the 'Sandbox' management group and indicator to create it or not.
  final pulumi.Input<SandboxManagementGroupProperties?>? sandboxMgMetadata,

  /// Tags are key-value pairs that can be assigned to a resource to organize and manage it more effectively. Example: {'name': 'a tag name', 'value': 'a tag value'}
  final pulumi.Input<List<Tags>?>? tags,

  /// The assigned policies of the parent management group.
  final pulumi.Input<ManagementGroupProperties?>? topLevelMgMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBastionCreationOption': azureBastionCreationOption,
      'azureBastionSubnetCidrBlock': ?azureBastionSubnetCidrBlock,
      'customNamingConvention':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomNamingConvention>,
            List<Map<String, dynamic>>
          >(
            customNamingConvention,
            (value) =>
                pulumi.Input.encodeList<
                  CustomNamingConvention,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ddosProtectionCreationOption': ddosProtectionCreationOption,
      'decommissionedMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            DecommissionedManagementGroupProperties,
            Map<String, dynamic>
          >(decommissionedMgMetadata, (value) => value.toMap()),
      'existingAzureBastionId': ?existingAzureBastionId,
      'existingDdosProtectionId': ?existingDdosProtectionId,
      'existingLogAnalyticsWorkspaceId': ?existingLogAnalyticsWorkspaceId,
      'firewallCreationOption': firewallCreationOption,
      'firewallSubnetCidrBlock': ?firewallSubnetCidrBlock,
      'gatewaySubnetCidrBlock': gatewaySubnetCidrBlock,
      'hubNetworkCidrBlock': hubNetworkCidrBlock,
      'landingZonesMgChildren':
          ?pulumi.Input.mapOptionalInputValue<
            List<LandingZoneManagementGroupProperties>,
            List<Map<String, dynamic>>
          >(
            landingZonesMgChildren,
            (value) =>
                pulumi.Input.encodeList<
                  LandingZoneManagementGroupProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'landingZonesMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementGroupProperties,
            Map<String, dynamic>
          >(landingZonesMgMetadata, (value) => value.toMap()),
      'logAnalyticsWorkspaceCreationOption':
          logAnalyticsWorkspaceCreationOption,
      'logRetentionInDays': logRetentionInDays,
      'managedIdentity':
          pulumi.Input.mapInputValue<
            ManagedIdentityProperties,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
      'namingConventionFormula': ?namingConventionFormula,
      'platformConnectivityMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementGroupProperties,
            Map<String, dynamic>
          >(platformConnectivityMgMetadata, (value) => value.toMap()),
      'platformIdentityMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementGroupProperties,
            Map<String, dynamic>
          >(platformIdentityMgMetadata, (value) => value.toMap()),
      'platformManagementMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementGroupProperties,
            Map<String, dynamic>
          >(platformManagementMgMetadata, (value) => value.toMap()),
      'platformMgChildren':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlatformManagementGroupProperties>,
            List<Map<String, dynamic>>
          >(
            platformMgChildren,
            (value) =>
                pulumi.Input.encodeList<
                  PlatformManagementGroupProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementGroupProperties,
            Map<String, dynamic>
          >(platformMgMetadata, (value) => value.toMap()),
      'sandboxMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            SandboxManagementGroupProperties,
            Map<String, dynamic>
          >(sandboxMgMetadata, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tags>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tags, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'topLevelMgMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementGroupProperties,
            Map<String, dynamic>
          >(topLevelMgMetadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBastionCreationOption: pulumi.decodeInput(
        map['azureBastionCreationOption'],
        (value) => value,
      ),
      azureBastionSubnetCidrBlock: pulumi.decodeOptionalInput(
        map['azureBastionSubnetCidrBlock'],
        pulumi.decodeString,
      ),
      customNamingConvention: pulumi.decodeOptionalInput(
        map['customNamingConvention'],
        (value) =>
            pulumi.decodeObjectList(value, CustomNamingConvention.fromMap),
      ),
      ddosProtectionCreationOption: pulumi.decodeInput(
        map['ddosProtectionCreationOption'],
        (value) => value,
      ),
      decommissionedMgMetadata: pulumi.decodeOptionalObjectInput(
        map['decommissionedMgMetadata'],
        DecommissionedManagementGroupProperties.fromMap,
      ),
      existingAzureBastionId: pulumi.decodeOptionalInput(
        map['existingAzureBastionId'],
        pulumi.decodeString,
      ),
      existingDdosProtectionId: pulumi.decodeOptionalInput(
        map['existingDdosProtectionId'],
        pulumi.decodeString,
      ),
      existingLogAnalyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['existingLogAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      firewallCreationOption: pulumi.decodeInput(
        map['firewallCreationOption'],
        (value) => value,
      ),
      firewallSubnetCidrBlock: pulumi.decodeOptionalInput(
        map['firewallSubnetCidrBlock'],
        pulumi.decodeString,
      ),
      gatewaySubnetCidrBlock: pulumi.decodeInput(
        map['gatewaySubnetCidrBlock'],
        pulumi.decodeString,
      ),
      hubNetworkCidrBlock: pulumi.decodeInput(
        map['hubNetworkCidrBlock'],
        pulumi.decodeString,
      ),
      landingZonesMgChildren: pulumi.decodeOptionalInput(
        map['landingZonesMgChildren'],
        (value) => pulumi.decodeObjectList(
          value,
          LandingZoneManagementGroupProperties.fromMap,
        ),
      ),
      landingZonesMgMetadata: pulumi.decodeOptionalObjectInput(
        map['landingZonesMgMetadata'],
        ManagementGroupProperties.fromMap,
      ),
      logAnalyticsWorkspaceCreationOption: pulumi.decodeInput(
        map['logAnalyticsWorkspaceCreationOption'],
        (value) => value,
      ),
      logRetentionInDays: pulumi.decodeInput(
        map['logRetentionInDays'],
        pulumi.decodeNumber,
      ),
      managedIdentity: pulumi.decodeObjectInput(
        map['managedIdentity'],
        ManagedIdentityProperties.fromMap,
      ),
      namingConventionFormula: pulumi.decodeOptionalInput(
        map['namingConventionFormula'],
        pulumi.decodeString,
      ),
      platformConnectivityMgMetadata: pulumi.decodeOptionalObjectInput(
        map['platformConnectivityMgMetadata'],
        ManagementGroupProperties.fromMap,
      ),
      platformIdentityMgMetadata: pulumi.decodeOptionalObjectInput(
        map['platformIdentityMgMetadata'],
        ManagementGroupProperties.fromMap,
      ),
      platformManagementMgMetadata: pulumi.decodeOptionalObjectInput(
        map['platformManagementMgMetadata'],
        ManagementGroupProperties.fromMap,
      ),
      platformMgChildren: pulumi.decodeOptionalInput(
        map['platformMgChildren'],
        (value) => pulumi.decodeObjectList(
          value,
          PlatformManagementGroupProperties.fromMap,
        ),
      ),
      platformMgMetadata: pulumi.decodeOptionalObjectInput(
        map['platformMgMetadata'],
        ManagementGroupProperties.fromMap,
      ),
      sandboxMgMetadata: pulumi.decodeOptionalObjectInput(
        map['sandboxMgMetadata'],
        SandboxManagementGroupProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tags.fromMap),
      ),
      topLevelMgMetadata: pulumi.decodeOptionalObjectInput(
        map['topLevelMgMetadata'],
        ManagementGroupProperties.fromMap,
      ),
    );
  }
}
