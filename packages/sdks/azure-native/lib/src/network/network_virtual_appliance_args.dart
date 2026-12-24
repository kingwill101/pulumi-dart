// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delegation_properties.dart';
import 'internet_ingress_public_ips_properties.dart';
import 'managed_service_identity.dart';
import 'network_virtual_appliance_properties_format_network_profile.dart';
import 'sub_resource.dart';
import 'virtual_appliance_additional_nic_properties.dart';
import 'virtual_appliance_sku_properties.dart';

/// {@template pulumi_network_network_virtual_appliance_args_doc}
/// The set of arguments for NetworkVirtualAppliance.
/// {@endtemplate}
/// {@macro pulumi_network_network_virtual_appliance_args_doc}
class const NetworkVirtualApplianceArgs({
  /// Details required for Additional Network Interface.
  final pulumi.Input<List<VirtualApplianceAdditionalNicProperties>?>?
  additionalNics,

  /// BootStrapConfigurationBlobs storage URLs.
  final pulumi.Input<List<String>?>? bootStrapConfigurationBlobs,

  /// CloudInitConfiguration string in plain text.
  final pulumi.Input<String?>? cloudInitConfiguration,

  /// CloudInitConfigurationBlob storage URLs.
  final pulumi.Input<List<String>?>? cloudInitConfigurationBlobs,

  /// The delegation for the Virtual Appliance
  final pulumi.Input<DelegationProperties?>? delegation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The service principal that has read access to cloud-init and config blob.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// List of Resource Uri of Public IPs for Internet Ingress Scenario.
  final pulumi.Input<List<InternetIngressPublicIpsProperties>?>?
  internetIngressPublicIps,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Network Profile containing configurations for Public and Private NIC.
  final pulumi.Input<NetworkVirtualAppliancePropertiesFormatNetworkProfile?>?
  networkProfile,

  /// The name of Network Virtual Appliance.
  final pulumi.Input<String?>? networkVirtualApplianceName,

  /// Network Virtual Appliance SKU.
  final pulumi.Input<VirtualApplianceSkuProperties?>? nvaSku,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Public key for SSH login.
  final pulumi.Input<String?>? sshPublicKey,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VirtualAppliance ASN. Microsoft private, public and IANA reserved ASN are not supported.
  final pulumi.Input<double?>? virtualApplianceAsn,

  /// The Virtual Hub where Network Virtual Appliance is being deployed.
  final pulumi.Input<SubResource?>? virtualHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalNics':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualApplianceAdditionalNicProperties>,
            List<Map<String, dynamic>>
          >(
            additionalNics,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualApplianceAdditionalNicProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootStrapConfigurationBlobs': ?bootStrapConfigurationBlobs,
      'cloudInitConfiguration': ?cloudInitConfiguration,
      'cloudInitConfigurationBlobs': ?cloudInitConfigurationBlobs,
      'delegation':
          ?pulumi.Input.mapOptionalInputValue<
            DelegationProperties,
            Map<String, dynamic>
          >(delegation, (value) => value.toMap()),
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'internetIngressPublicIps':
          ?pulumi.Input.mapOptionalInputValue<
            List<InternetIngressPublicIpsProperties>,
            List<Map<String, dynamic>>
          >(
            internetIngressPublicIps,
            (value) =>
                pulumi.Input.encodeList<
                  InternetIngressPublicIpsProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualAppliancePropertiesFormatNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'networkVirtualApplianceName': ?networkVirtualApplianceName,
      'nvaSku':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualApplianceSkuProperties,
            Map<String, dynamic>
          >(nvaSku, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sshPublicKey': ?sshPublicKey,
      'tags': ?tags,
      'virtualApplianceAsn': ?virtualApplianceAsn,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalNics: pulumi.decodeOptionalInput(
        map['additionalNics'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualApplianceAdditionalNicProperties.fromMap,
        ),
      ),
      bootStrapConfigurationBlobs: pulumi.decodeOptionalInput(
        map['bootStrapConfigurationBlobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cloudInitConfiguration: pulumi.decodeOptionalInput(
        map['cloudInitConfiguration'],
        pulumi.decodeString,
      ),
      cloudInitConfigurationBlobs: pulumi.decodeOptionalInput(
        map['cloudInitConfigurationBlobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      delegation: pulumi.decodeOptionalObjectInput(
        map['delegation'],
        DelegationProperties.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      internetIngressPublicIps: pulumi.decodeOptionalInput(
        map['internetIngressPublicIps'],
        (value) => pulumi.decodeObjectList(
          value,
          InternetIngressPublicIpsProperties.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkVirtualAppliancePropertiesFormatNetworkProfile.fromMap,
      ),
      networkVirtualApplianceName: pulumi.decodeOptionalInput(
        map['networkVirtualApplianceName'],
        pulumi.decodeString,
      ),
      nvaSku: pulumi.decodeOptionalObjectInput(
        map['nvaSku'],
        VirtualApplianceSkuProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sshPublicKey: pulumi.decodeOptionalInput(
        map['sshPublicKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualApplianceAsn: pulumi.decodeOptionalInput(
        map['virtualApplianceAsn'],
        pulumi.decodeNumber,
      ),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        SubResource.fromMap,
      ),
    );
  }
}
