// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delegation_properties_response.dart';
import 'internet_ingress_public_ips_properties_response.dart';
import 'managed_service_identity_response.dart';
import 'network_virtual_appliance_properties_format_response_network_profile.dart';
import 'partner_managed_resource_properties_response.dart';
import 'sub_resource_response.dart';
import 'virtual_appliance_additional_nic_properties_response.dart';
import 'virtual_appliance_nic_properties_response.dart';
import 'virtual_appliance_sku_properties_response.dart';

/// Result data returned by getNetworkVirtualAppliance.
class const GetNetworkVirtualApplianceResult({
  /// Details required for Additional Network Interface.
  final List<VirtualApplianceAdditionalNicPropertiesResponse>? additionalNics,

  /// Address Prefix.
  final String? addressPrefix,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// BootStrapConfigurationBlobs storage URLs.
  final List<String>? bootStrapConfigurationBlobs,

  /// CloudInitConfiguration string in plain text.
  final String? cloudInitConfiguration,

  /// CloudInitConfigurationBlob storage URLs.
  final List<String>? cloudInitConfigurationBlobs,

  /// The delegation for the Virtual Appliance
  final DelegationPropertiesResponse? delegation,

  /// The deployment type. PartnerManaged for the SaaS NVA
  final String? deploymentType,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The service principal that has read access to cloud-init and config blob.
  final ManagedServiceIdentityResponse? identity,

  /// List of references to InboundSecurityRules.
  final List<SubResourceResponse>? inboundSecurityRules,

  /// List of Resource Uri of Public IPs for Internet Ingress Scenario.
  final List<InternetIngressPublicIpsPropertiesResponse>?
  internetIngressPublicIps,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Network Profile containing configurations for Public and Private NIC.
  final NetworkVirtualAppliancePropertiesFormatResponseNetworkProfile?
  networkProfile,

  /// Network Virtual Appliance SKU.
  final VirtualApplianceSkuPropertiesResponse? nvaSku,

  /// The delegation for the Virtual Appliance
  final PartnerManagedResourcePropertiesResponse? partnerManagedResource,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Public key for SSH login.
  final String? sshPublicKey,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// VirtualAppliance ASN. Microsoft private, public and IANA reserved ASN are not supported.
  final double? virtualApplianceAsn,

  /// List of references to VirtualApplianceConnections.
  final List<SubResourceResponse>? virtualApplianceConnections,

  /// List of Virtual Appliance Network Interfaces.
  final List<VirtualApplianceNicPropertiesResponse>? virtualApplianceNics,

  /// List of references to VirtualApplianceSite.
  final List<SubResourceResponse>? virtualApplianceSites,

  /// The Virtual Hub where Network Virtual Appliance is being deployed.
  final SubResourceResponse? virtualHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalNics': ?switch (additionalNics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualApplianceAdditionalNicPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'addressPrefix': ?addressPrefix,
      'azureApiVersion': ?azureApiVersion,
      'bootStrapConfigurationBlobs': ?bootStrapConfigurationBlobs,
      'cloudInitConfiguration': ?cloudInitConfiguration,
      'cloudInitConfigurationBlobs': ?cloudInitConfigurationBlobs,
      'delegation': ?delegation?.toMap(),
      'deploymentType': ?deploymentType,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'inboundSecurityRules': ?switch (inboundSecurityRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'internetIngressPublicIps': ?switch (internetIngressPublicIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            InternetIngressPublicIpsPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'nvaSku': ?nvaSku?.toMap(),
      'partnerManagedResource': ?partnerManagedResource?.toMap(),
      'provisioningState': ?provisioningState,
      'sshPublicKey': ?sshPublicKey,
      'tags': ?tags,
      'type': ?type,
      'virtualApplianceAsn': ?virtualApplianceAsn,
      'virtualApplianceConnections': ?switch (virtualApplianceConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'virtualApplianceNics': ?switch (virtualApplianceNics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualApplianceNicPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'virtualApplianceSites': ?switch (virtualApplianceSites) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'virtualHub': ?virtualHub?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalNics: pulumi.decodeOptional(
        map['additionalNics'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualApplianceAdditionalNicPropertiesResponse.fromMap,
        ),
      ),
      addressPrefix: pulumi.decodeOptional(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bootStrapConfigurationBlobs: pulumi.decodeOptional(
        map['bootStrapConfigurationBlobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cloudInitConfiguration: pulumi.decodeOptional(
        map['cloudInitConfiguration'],
        pulumi.decodeString,
      ),
      cloudInitConfigurationBlobs: pulumi.decodeOptional(
        map['cloudInitConfigurationBlobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      delegation: pulumi.decodeNullableObject(
        map['delegation'],
        DelegationPropertiesResponse.fromMap,
      ),
      deploymentType: pulumi.decodeOptional(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      inboundSecurityRules: pulumi.decodeOptional(
        map['inboundSecurityRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      internetIngressPublicIps: pulumi.decodeOptional(
        map['internetIngressPublicIps'],
        (value) => pulumi.decodeObjectList(
          value,
          InternetIngressPublicIpsPropertiesResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkVirtualAppliancePropertiesFormatResponseNetworkProfile.fromMap,
      ),
      nvaSku: pulumi.decodeNullableObject(
        map['nvaSku'],
        VirtualApplianceSkuPropertiesResponse.fromMap,
      ),
      partnerManagedResource: pulumi.decodeNullableObject(
        map['partnerManagedResource'],
        PartnerManagedResourcePropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sshPublicKey: pulumi.decodeOptional(
        map['sshPublicKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualApplianceAsn: pulumi.decodeOptional(
        map['virtualApplianceAsn'],
        pulumi.decodeNumber,
      ),
      virtualApplianceConnections: pulumi.decodeOptional(
        map['virtualApplianceConnections'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      virtualApplianceNics: pulumi.decodeOptional(
        map['virtualApplianceNics'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualApplianceNicPropertiesResponse.fromMap,
        ),
      ),
      virtualApplianceSites: pulumi.decodeOptional(
        map['virtualApplianceSites'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      virtualHub: pulumi.decodeNullableObject(
        map['virtualHub'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
