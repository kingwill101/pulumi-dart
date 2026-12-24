// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ddos_settings_response.dart';
import 'extended_location_response.dart';
import 'ip_tag_response.dart';
import 'ipconfiguration_response.dart';
import 'nat_gateway_response.dart';
import 'public_ipaddress_dns_settings_response.dart';
import 'public_ipaddress_response.dart';
import 'public_ipaddress_sku_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getPublicIPAddress.
class const GetPublicIPAddressResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The DDoS protection custom policy associated with the public IP address.
  final DdosSettingsResponse? ddosSettings,

  /// Specify what happens to the public IP address when the VM using it is deleted
  final String? deleteOption,

  /// The FQDN of the DNS record associated with the public IP address.
  final PublicIPAddressDnsSettingsResponse? dnsSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The extended location of the public ip address.
  final ExtendedLocationResponse? extendedLocation,

  /// Resource ID.
  final String? id,

  /// The idle timeout of the public IP address.
  final int? idleTimeoutInMinutes,

  /// The IP address associated with the public IP address resource.
  final String? ipAddress,

  /// The IP configuration associated with the public IP address.
  final IPConfigurationResponse? ipConfiguration,

  /// The list of tags associated with the public IP address.
  final List<IpTagResponse>? ipTags,

  /// The linked public IP address of the public IP address resource.
  final PublicIPAddressResponse? linkedPublicIPAddress,

  /// Resource location.
  final String? location,

  /// Migration phase of Public IP Address.
  final String? migrationPhase,

  /// Resource name.
  final String? name,

  /// The NatGateway for the Public IP address.
  final NatGatewayResponse? natGateway,

  /// The provisioning state of the public IP address resource.
  final String? provisioningState,

  /// The public IP address version.
  final String? publicIPAddressVersion,

  /// The public IP address allocation method.
  final String? publicIPAllocationMethod,

  /// The Public IP Prefix this Public IP Address should be allocated from.
  final SubResourceResponse? publicIPPrefix,

  /// The resource GUID property of the public IP address resource.
  final String? resourceGuid,

  /// The service public IP address of the public IP address resource.
  final PublicIPAddressResponse? servicePublicIPAddress,

  /// The public IP address SKU.
  final PublicIPAddressSkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'ddosSettings': ?ddosSettings?.toMap(),
      'deleteOption': ?deleteOption,
      'dnsSettings': ?dnsSettings?.toMap(),
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipAddress': ?ipAddress,
      'ipConfiguration': ?ipConfiguration?.toMap(),
      'ipTags': ?switch (ipTags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IpTagResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'linkedPublicIPAddress': ?linkedPublicIPAddress?.toMap(),
      'location': ?location,
      'migrationPhase': ?migrationPhase,
      'name': ?name,
      'natGateway': ?natGateway?.toMap(),
      'provisioningState': ?provisioningState,
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIPAllocationMethod': ?publicIPAllocationMethod,
      'publicIPPrefix': ?publicIPPrefix?.toMap(),
      'resourceGuid': ?resourceGuid,
      'servicePublicIPAddress': ?servicePublicIPAddress?.toMap(),
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      ddosSettings: pulumi.decodeNullableObject(
        map['ddosSettings'],
        DdosSettingsResponse.fromMap,
      ),
      deleteOption: pulumi.decodeOptional(
        map['deleteOption'],
        pulumi.decodeString,
      ),
      dnsSettings: pulumi.decodeNullableObject(
        map['dnsSettings'],
        PublicIPAddressDnsSettingsResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptional(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      ipConfiguration: pulumi.decodeNullableObject(
        map['ipConfiguration'],
        IPConfigurationResponse.fromMap,
      ),
      ipTags: pulumi.decodeOptional(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTagResponse.fromMap),
      ),
      linkedPublicIPAddress: pulumi.decodeNullableObject(
        map['linkedPublicIPAddress'],
        PublicIPAddressResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      migrationPhase: pulumi.decodeOptional(
        map['migrationPhase'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natGateway: pulumi.decodeNullableObject(
        map['natGateway'],
        NatGatewayResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddressVersion: pulumi.decodeOptional(
        map['publicIPAddressVersion'],
        pulumi.decodeString,
      ),
      publicIPAllocationMethod: pulumi.decodeOptional(
        map['publicIPAllocationMethod'],
        pulumi.decodeString,
      ),
      publicIPPrefix: pulumi.decodeNullableObject(
        map['publicIPPrefix'],
        SubResourceResponse.fromMap,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      servicePublicIPAddress: pulumi.decodeNullableObject(
        map['servicePublicIPAddress'],
        PublicIPAddressResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        PublicIPAddressSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
