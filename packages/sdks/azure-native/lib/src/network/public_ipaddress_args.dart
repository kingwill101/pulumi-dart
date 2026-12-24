// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ddos_settings.dart';
import 'extended_location.dart';
import 'ip_tag.dart';
import 'nat_gateway.dart';
import 'public_ipaddress.dart';
import 'public_ipaddress_dns_settings.dart';
import 'public_ipaddress_sku.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_public_ipaddress_args_doc}
/// The set of arguments for PublicIPAddress.
/// {@endtemplate}
/// {@macro pulumi_network_public_ipaddress_args_doc}
class const PublicIPAddressArgs({
  /// The DDoS protection custom policy associated with the public IP address.
  final pulumi.Input<DdosSettings?>? ddosSettings,

  /// Specify what happens to the public IP address when the VM using it is deleted
  final pulumi.Input<dynamic>? deleteOption,

  /// The FQDN of the DNS record associated with the public IP address.
  final pulumi.Input<PublicIPAddressDnsSettings?>? dnsSettings,

  /// The extended location of the public ip address.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The idle timeout of the public IP address.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The IP address associated with the public IP address resource.
  final pulumi.Input<String?>? ipAddress,

  /// The list of tags associated with the public IP address.
  final pulumi.Input<List<IpTag>?>? ipTags,

  /// The linked public IP address of the public IP address resource.
  final pulumi.Input<PublicIPAddress?>? linkedPublicIPAddress,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Migration phase of Public IP Address.
  final pulumi.Input<dynamic>? migrationPhase,

  /// The NatGateway for the Public IP address.
  final pulumi.Input<NatGateway?>? natGateway,

  /// The public IP address version.
  final pulumi.Input<dynamic>? publicIPAddressVersion,

  /// The public IP address allocation method.
  final pulumi.Input<dynamic>? publicIPAllocationMethod,

  /// The Public IP Prefix this Public IP Address should be allocated from.
  final pulumi.Input<SubResource?>? publicIPPrefix,

  /// The name of the public IP address.
  final pulumi.Input<String?>? publicIpAddressName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The service public IP address of the public IP address resource.
  final pulumi.Input<PublicIPAddress?>? servicePublicIPAddress,

  /// The public IP address SKU.
  final pulumi.Input<PublicIPAddressSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DdosSettings,
            Map<String, dynamic>
          >(ddosSettings, (value) => value.toMap()),
      'deleteOption': ?deleteOption,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipAddress': ?ipAddress,
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpTag>,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) => pulumi.Input.encodeList<IpTag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'linkedPublicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddress,
            Map<String, dynamic>
          >(linkedPublicIPAddress, (value) => value.toMap()),
      'location': ?location,
      'migrationPhase': ?migrationPhase,
      'natGateway':
          ?pulumi.Input.mapOptionalInputValue<NatGateway, Map<String, dynamic>>(
            natGateway,
            (value) => value.toMap(),
          ),
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIPAllocationMethod': ?publicIPAllocationMethod,
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
      'publicIpAddressName': ?publicIpAddressName,
      'resourceGroupName': resourceGroupName,
      'servicePublicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddress,
            Map<String, dynamic>
          >(servicePublicIPAddress, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosSettings: pulumi.decodeOptionalObjectInput(
        map['ddosSettings'],
        DdosSettings.fromMap,
      ),
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        (value) => value,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        PublicIPAddressDnsSettings.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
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
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTag.fromMap),
      ),
      linkedPublicIPAddress: pulumi.decodeOptionalObjectInput(
        map['linkedPublicIPAddress'],
        PublicIPAddress.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      migrationPhase: pulumi.decodeOptionalInput(
        map['migrationPhase'],
        (value) => value,
      ),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        NatGateway.fromMap,
      ),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        (value) => value,
      ),
      publicIPAllocationMethod: pulumi.decodeOptionalInput(
        map['publicIPAllocationMethod'],
        (value) => value,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResource.fromMap,
      ),
      publicIpAddressName: pulumi.decodeOptionalInput(
        map['publicIpAddressName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePublicIPAddress: pulumi.decodeOptionalObjectInput(
        map['servicePublicIPAddress'],
        PublicIPAddress.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PublicIPAddressSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
