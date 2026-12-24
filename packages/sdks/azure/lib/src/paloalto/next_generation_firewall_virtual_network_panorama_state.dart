// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'next_generation_firewall_virtual_network_panorama_destination_nat.dart';
import 'next_generation_firewall_virtual_network_panorama_dns_settings.dart';
import 'next_generation_firewall_virtual_network_panorama_network_profile.dart';
import 'next_generation_firewall_virtual_network_panorama_panorama.dart';

/// Input properties used for looking up and filtering NextGenerationFirewallVirtualNetworkPanorama resources.
class const NextGenerationFirewallVirtualNetworkPanoramaState({
  /// One or more `destinationNat` blocks as defined below.
  final pulumi.Input<
    List<NextGenerationFirewallVirtualNetworkPanoramaDestinationNat>?
  >?
  destinationNats,

  /// A `dnsSettings` block as defined below.
  final pulumi.Input<NextGenerationFirewallVirtualNetworkPanoramaDnsSettings?>?
  dnsSettings,

  /// The Azure Region where the Palo Alto Next Generation Firewall Virtual Network Panorama should exist. Changing this forces a new Palo Alto Next Generation Firewall Virtual Network Panorama to be created.
  final pulumi.Input<String?>? location,

  /// The marketplace offer ID. Defaults to `panSwfwCloudNgfw`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? marketplaceOfferId,

  /// The name which should be used for this Palo Alto Next Generation Firewall Virtual Network Panorama. Changing this forces a new Palo Alto Next Generation Firewall Virtual Network Panorama to be created.
  final pulumi.Input<String?>? name,

  /// A `networkProfile` block as defined below.
  final pulumi.Input<
    NextGenerationFirewallVirtualNetworkPanoramaNetworkProfile?
  >?
  networkProfile,

  /// The base64 encoded configuration registration string as defined by your Panorama Server for your Cloud Device Group.
  final pulumi.Input<String?>? panoramaBase64Config,

  /// A `panorama` block as defined below.
  final pulumi.Input<
    List<NextGenerationFirewallVirtualNetworkPanoramaPanorama>?
  >?
  panoramas,

  /// The billing plan ID as published by Liftr.PAN. Defaults to `panw-cloud-ngfw-payg`.
  ///
  /// &gt; **Note:** The former `planId` `panw-cloud-ngfw-payg` is defined as stop sell, but has been set as the default to not break any existing resources that were originally provisioned with it. Users need to explicitly set `planId` to `panw-cngfw-payg` when creating new resources.
  final pulumi.Input<String?>? planId,

  /// The name of the Resource Group where the Palo Alto Next Generation Firewall Virtual Network Panorama should exist. Changing this forces a new Palo Alto Next Generation Firewall Virtual Network Panorama to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Palo Alto Next Generation Firewall Virtual Network Panorama.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationNats':
          ?pulumi.Input.mapOptionalInputValue<
            List<NextGenerationFirewallVirtualNetworkPanoramaDestinationNat>,
            List<Map<String, dynamic>>
          >(
            destinationNats,
            (value) =>
                pulumi.Input.encodeList<
                  NextGenerationFirewallVirtualNetworkPanoramaDestinationNat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualNetworkPanoramaDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'location': ?location,
      'marketplaceOfferId': ?marketplaceOfferId,
      'name': ?name,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NextGenerationFirewallVirtualNetworkPanoramaNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'panoramaBase64Config': ?panoramaBase64Config,
      'panoramas':
          ?pulumi.Input.mapOptionalInputValue<
            List<NextGenerationFirewallVirtualNetworkPanoramaPanorama>,
            List<Map<String, dynamic>>
          >(
            panoramas,
            (value) =>
                pulumi.Input.encodeList<
                  NextGenerationFirewallVirtualNetworkPanoramaPanorama,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'planId': ?planId,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationNats: pulumi.decodeOptionalInput(
        map['destinationNats'],
        (value) => pulumi.decodeObjectList(
          value,
          NextGenerationFirewallVirtualNetworkPanoramaDestinationNat.fromMap,
        ),
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        NextGenerationFirewallVirtualNetworkPanoramaDnsSettings.fromMap,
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
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NextGenerationFirewallVirtualNetworkPanoramaNetworkProfile.fromMap,
      ),
      panoramaBase64Config: pulumi.decodeOptionalInput(
        map['panoramaBase64Config'],
        pulumi.decodeString,
      ),
      panoramas: pulumi.decodeOptionalInput(
        map['panoramas'],
        (value) => pulumi.decodeObjectList(
          value,
          NextGenerationFirewallVirtualNetworkPanoramaPanorama.fromMap,
        ),
      ),
      planId: pulumi.decodeOptionalInput(map['planId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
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
