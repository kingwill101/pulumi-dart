// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'next_generation_firewall_virtual_hub_local_rulestack_destination_nat.dart';
import 'next_generation_firewall_virtual_hub_local_rulestack_dns_settings.dart';
import 'next_generation_firewall_virtual_hub_local_rulestack_network_profile.dart';

/// Input properties used for looking up and filtering NextGenerationFirewallVirtualHubLocalRulestack resources.
class const NextGenerationFirewallVirtualHubLocalRulestackState({
  /// One or more `destinationNat` blocks as defined below.
  final pulumi.Input<
    List<NextGenerationFirewallVirtualHubLocalRulestackDestinationNat>?
  >?
  destinationNats,

  /// A `dnsSettings` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualHubLocalRulestackDnsSettings?
  >?
  dnsSettings,

  /// The marketplace offer ID. Defaults to `panSwfwCloudNgfw`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? marketplaceOfferId,

  /// The name which should be used for this Palo Alto Next Generation Firewall VHub Local Rulestack. Changing this forces a new Palo Alto Next Generation Firewall VHub Local Rulestack to be created.
  final pulumi.Input<String?>? name,

  /// A `networkProfile` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualHubLocalRulestackNetworkProfile?
  >?
  networkProfile,

  /// The billing plan ID as published by Liftr.PAN. Defaults to `panw-cloud-ngfw-payg`.
  ///
  /// &gt; **Note:** The former `planId` `panw-cloud-ngfw-payg` is defined as stop sell, but has been set as the default to not break any existing resources that were originally provisioned with it. Users need to explicitly set `planId` to `panw-cngfw-payg` when creating new resources.
  final pulumi.Input<String?>? planId,

  /// The name of the Resource Group where the Palo Alto Next Generation Firewall VHub Local Rulestack should exist. Changing this forces a new Palo Alto Next Generation Firewall VHub Local Rulestack to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the Local Rulestack to be used for this Next Generation Firewall.
  final pulumi.Input<String?>? rulestackId,

  /// A mapping of tags which should be assigned to the Palo Alto Next Generation Firewall VHub Local Rulestack.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationNats':
          ?pulumi.Input.mapOptionalInputValue<
            List<NextGenerationFirewallVirtualHubLocalRulestackDestinationNat>,
            List<Map<String, dynamic>>
          >(
            destinationNats,
            (value) =>
                pulumi.Input.encodeList<
                  NextGenerationFirewallVirtualHubLocalRulestackDestinationNat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualHubLocalRulestackDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'marketplaceOfferId': ?marketplaceOfferId,
      'name': ?name,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualHubLocalRulestackNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'planId': ?planId,
      'resourceGroupName': ?resourceGroupName,
      'rulestackId': ?rulestackId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationNats: pulumi.decodeOptionalInput(
        map['destinationNats'],
        (value) => pulumi.decodeObjectList(
          value,
          NextGenerationFirewallVirtualHubLocalRulestackDestinationNat.fromMap,
        ),
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        NextGenerationFirewallVirtualHubLocalRulestackDnsSettings.fromMap,
      ),
      marketplaceOfferId: pulumi.decodeOptionalInput(
        map['marketplaceOfferId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NextGenerationFirewallVirtualHubLocalRulestackNetworkProfile.fromMap,
      ),
      planId: pulumi.decodeOptionalInput(map['planId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rulestackId: pulumi.decodeOptionalInput(
        map['rulestackId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
