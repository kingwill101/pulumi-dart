// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'next_generation_firewall_virtual_hub_strata_cloud_manager_destination_nat.dart';
import 'next_generation_firewall_virtual_hub_strata_cloud_manager_dns_settings.dart';
import 'next_generation_firewall_virtual_hub_strata_cloud_manager_identity.dart';
import 'next_generation_firewall_virtual_hub_strata_cloud_manager_network_profile.dart';

/// {@template pulumi_paloalto_next_generation_firewall_virtual_hub_strata_cloud_manager_next_generation_firewall_virtual_hub_strata_cloud_manager_args_doc}
/// The set of arguments for NextGenerationFirewallVirtualHubStrataCloudManager.
/// {@endtemplate}
/// {@macro pulumi_paloalto_next_generation_firewall_virtual_hub_strata_cloud_manager_next_generation_firewall_virtual_hub_strata_cloud_manager_args_doc}
class const NextGenerationFirewallVirtualHubStrataCloudManagerArgs({
  /// One or more `destinationNat` blocks as defined below.
  final pulumi.Input<
    List<NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNat>?
  >?
  destinationNats,

  /// A `dnsSettings` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualHubStrataCloudManagerDnsSettings?
  >?
  dnsSettings,

  /// A `identity` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualHubStrataCloudManagerIdentity?
  >?
  identity,

  /// The Azure Region where the Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager should exist. Changing this forces a new Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the marketplace offer. Defaults to `panSwfwCloudNgfw`. Changing this forces a new Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager to be created.
  final pulumi.Input<String?>? marketplaceOfferId,

  /// The name which should be used for this Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager. Changing this forces a new Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager to be created.
  final pulumi.Input<String?>? name,

  /// A `networkProfile` block as defined below.
  required final pulumi.Input<
    NextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile
  >
  networkProfile,

  /// The ID of the billing plan. Defaults to `panw-cngfw-payg`.
  final pulumi.Input<String?>? planId,

  /// The name of the Resource Group where the Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager should exist. Changing this forces a new Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Strata Cloud Manager name which is intended to manage the policy for this firewall.
  required final pulumi.Input<String> strataCloudManagerTenantName,

  /// A mapping of tags which should be assigned to the Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationNats':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNat
            >,
            List<Map<String, dynamic>>
          >(
            destinationNats,
            (value) =>
                pulumi.Input.encodeList<
                  NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualHubStrataCloudManagerDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualHubStrataCloudManagerIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'marketplaceOfferId': ?marketplaceOfferId,
      'name': ?name,
      'networkProfile':
          pulumi.Input.mapInputValue<
            NextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'planId': ?planId,
      'resourceGroupName': resourceGroupName,
      'strataCloudManagerTenantName': strataCloudManagerTenantName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationNats: pulumi.decodeOptionalInput(
        map['destinationNats'],
        (value) => pulumi.decodeObjectList(
          value,
          NextGenerationFirewallVirtualHubStrataCloudManagerDestinationNat
              .fromMap,
        ),
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        NextGenerationFirewallVirtualHubStrataCloudManagerDnsSettings.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        NextGenerationFirewallVirtualHubStrataCloudManagerIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      marketplaceOfferId: pulumi.decodeOptionalInput(
        map['marketplaceOfferId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeObjectInput(
        map['networkProfile'],
        NextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile
            .fromMap,
      ),
      planId: pulumi.decodeOptionalInput(map['planId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      strataCloudManagerTenantName: pulumi.decodeInput(
        map['strataCloudManagerTenantName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
