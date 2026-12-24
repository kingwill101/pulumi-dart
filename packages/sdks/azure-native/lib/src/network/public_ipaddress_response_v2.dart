// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ddos_settings_response.dart';
import 'extended_location_response.dart';
import 'ip_tag_response.dart';
import 'ipconfiguration_virtual_network_appliance_response.dart';
import 'nat_gateway_virtual_network_appliance_response.dart';
import 'public_ipaddress_dns_settings_response.dart';
import 'public_ipaddress_sku_response.dart';
import 'public_ipaddress_virtual_network_appliance_response.dart';
import 'sub_resource_response.dart';

/// Public IP address resource.
class const PublicIPAddressResponseV2({
  /// The DDoS protection custom policy associated with the public IP address.
  final pulumi.Input<DdosSettingsResponse?>? ddosSettings,

  /// Specify what happens to the public IP address when the VM using it is deleted
  final pulumi.Input<String?>? deleteOption,

  /// The FQDN of the DNS record associated with the public IP address.
  final pulumi.Input<PublicIPAddressDnsSettingsResponse?>? dnsSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The extended location of the public ip address.
  final pulumi.Input<ExtendedLocationResponse?>? extendedLocation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The idle timeout of the public IP address.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The IP address associated with the public IP address resource.
  final pulumi.Input<String?>? ipAddress,

  /// The IP configuration associated with the public IP address.
  required final pulumi.Input<IPConfigurationVirtualNetworkApplianceResponse>
  ipConfiguration,

  /// The list of tags associated with the public IP address.
  final pulumi.Input<List<IpTagResponse>?>? ipTags,

  /// The linked public IP address of the public IP address resource.
  final pulumi.Input<PublicIPAddressVirtualNetworkApplianceResponse?>?
  linkedPublicIPAddress,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Migration phase of Public IP Address.
  final pulumi.Input<String?>? migrationPhase,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The NatGateway for the Public IP address.
  final pulumi.Input<NatGatewayVirtualNetworkApplianceResponse?>? natGateway,

  /// The provisioning state of the public IP address resource.
  required final pulumi.Input<String> provisioningState,

  /// The public IP address version.
  final pulumi.Input<String?>? publicIPAddressVersion,

  /// The public IP address allocation method.
  final pulumi.Input<String?>? publicIPAllocationMethod,

  /// The Public IP Prefix this Public IP Address should be allocated from.
  final pulumi.Input<SubResourceResponse?>? publicIPPrefix,

  /// The resource GUID property of the public IP address resource.
  required final pulumi.Input<String> resourceGuid,

  /// The service public IP address of the public IP address resource.
  final pulumi.Input<PublicIPAddressVirtualNetworkApplianceResponse?>?
  servicePublicIPAddress,

  /// The public IP address SKU.
  final pulumi.Input<PublicIPAddressSkuResponse?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DdosSettingsResponse,
            Map<String, dynamic>
          >(ddosSettings, (value) => value.toMap()),
      'deleteOption': ?deleteOption,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressDnsSettingsResponse,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'etag': etag,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipAddress': ?ipAddress,
      'ipConfiguration':
          pulumi.Input.mapInputValue<
            IPConfigurationVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpTagResponse>,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) =>
                pulumi.Input.encodeList<IpTagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'linkedPublicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(linkedPublicIPAddress, (value) => value.toMap()),
      'location': ?location,
      'migrationPhase': ?migrationPhase,
      'name': name,
      'natGateway':
          ?pulumi.Input.mapOptionalInputValue<
            NatGatewayVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(natGateway, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIPAllocationMethod': ?publicIPAllocationMethod,
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
      'resourceGuid': resourceGuid,
      'servicePublicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(servicePublicIPAddress, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressSkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'type': type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosSettings: pulumi.decodeOptionalObjectInput(
        map['ddosSettings'],
        DdosSettingsResponse.fromMap,
      ),
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        pulumi.decodeString,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        PublicIPAddressDnsSettingsResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipConfiguration: pulumi.decodeObjectInput(
        map['ipConfiguration'],
        IPConfigurationVirtualNetworkApplianceResponse.fromMap,
      ),
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTagResponse.fromMap),
      ),
      linkedPublicIPAddress: pulumi.decodeOptionalObjectInput(
        map['linkedPublicIPAddress'],
        PublicIPAddressVirtualNetworkApplianceResponse.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      migrationPhase: pulumi.decodeOptionalInput(
        map['migrationPhase'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        NatGatewayVirtualNetworkApplianceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        pulumi.decodeString,
      ),
      publicIPAllocationMethod: pulumi.decodeOptionalInput(
        map['publicIPAllocationMethod'],
        pulumi.decodeString,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResourceResponse.fromMap,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      servicePublicIPAddress: pulumi.decodeOptionalObjectInput(
        map['servicePublicIPAddress'],
        PublicIPAddressVirtualNetworkApplianceResponse.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PublicIPAddressSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
