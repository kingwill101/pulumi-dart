// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'ip_tag.dart';
import 'nat_gateway.dart';
import 'public_ipprefix_sku.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_public_ipprefix_args_doc}
/// The set of arguments for PublicIPPrefix.
/// {@endtemplate}
/// {@macro pulumi_network_public_ipprefix_args_doc}
class const PublicIPPrefixArgs({
  /// The customIpPrefix that this prefix is associated with.
  final pulumi.Input<SubResource?>? customIPPrefix,

  /// The extended location of the public ip address.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The list of tags associated with the public IP prefix.
  final pulumi.Input<List<IpTag>?>? ipTags,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// NatGateway of Public IP Prefix.
  final pulumi.Input<NatGateway?>? natGateway,

  /// The Length of the Public IP Prefix.
  final pulumi.Input<int?>? prefixLength,

  /// The public IP address version.
  final pulumi.Input<dynamic>? publicIPAddressVersion,

  /// The name of the public IP prefix.
  final pulumi.Input<String?>? publicIpPrefixName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The public IP prefix SKU.
  final pulumi.Input<PublicIPPrefixSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(customIPPrefix, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'id': ?id,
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
      'location': ?location,
      'natGateway':
          ?pulumi.Input.mapOptionalInputValue<NatGateway, Map<String, dynamic>>(
            natGateway,
            (value) => value.toMap(),
          ),
      'prefixLength': ?prefixLength,
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIpPrefixName': ?publicIpPrefixName,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPPrefixSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customIPPrefix: pulumi.decodeOptionalObjectInput(
        map['customIPPrefix'],
        SubResource.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTag.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      natGateway: pulumi.decodeOptionalObjectInput(
        map['natGateway'],
        NatGateway.fromMap,
      ),
      prefixLength: pulumi.decodeOptionalInput(
        map['prefixLength'],
        pulumi.decodeInt,
      ),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        (value) => value,
      ),
      publicIpPrefixName: pulumi.decodeOptionalInput(
        map['publicIpPrefixName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PublicIPPrefixSku.fromMap,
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
