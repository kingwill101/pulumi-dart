// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPublicIpPrefix.
class const GetPublicIpPrefixResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Public IP address range, in CIDR notation.
  final String? ipPrefix,

  /// The supported Azure location where the resource exists.
  final String? location,
  final String? name,

  /// The number of bits of the prefix.
  final int? prefixLength,
  final String? resourceGroupName,

  /// The SKU of the Public IP Prefix.
  final String? sku,

  /// The SKU Tier of the Public IP.
  final String? skuTier,

  /// A mapping of tags to assigned to the resource.
  final Map<String, String>? tags,

  /// A list of Availability Zones in which this Public IP Prefix is located.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ipPrefix': ?ipPrefix,
      'location': ?location,
      'name': ?name,
      'prefixLength': ?prefixLength,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'skuTier': ?skuTier,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipPrefix: pulumi.decodeOptional(map['ipPrefix'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      prefixLength: pulumi.decodeOptional(
        map['prefixLength'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      skuTier: pulumi.decodeOptional(map['skuTier'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
