// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNatGateway.
class const GetNatGatewayResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The idle timeout in minutes which is used for the NAT Gateway.
  final int? idleTimeoutInMinutes,

  /// The location where the NAT Gateway exists.
  final String? location,
  final String? name,

  /// A list of existing Public IP Address resource IDs which the NAT Gateway is using.
  final List<String>? publicIpAddressIds,

  /// A list of existing Public IP Prefix resource IDs which the NAT Gateway is using.
  final List<String>? publicIpPrefixIds,
  final String? resourceGroupName,

  /// The Resource GUID of the NAT Gateway.
  final String? resourceGuid,

  /// The SKU used by the NAT Gateway.
  final String? skuName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// A list of Availability Zones which the NAT Gateway exists in.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'location': ?location,
      'name': ?name,
      'publicIpAddressIds': ?publicIpAddressIds,
      'publicIpPrefixIds': ?publicIpPrefixIds,
      'resourceGroupName': ?resourceGroupName,
      'resourceGuid': ?resourceGuid,
      'skuName': ?skuName,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptional(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicIpAddressIds: pulumi.decodeOptional(
        map['publicIpAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpPrefixIds: pulumi.decodeOptional(
        map['publicIpPrefixIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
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
