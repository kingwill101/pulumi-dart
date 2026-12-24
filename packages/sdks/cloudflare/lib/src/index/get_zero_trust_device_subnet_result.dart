// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_subnet_capacity.dart';

/// Result data returned by getZeroTrustDeviceSubnet.
class const GetZeroTrustDeviceSubnetResult({
  /// Cloudflare account ID
  final String? accountId,

  /// IP capacity information for the subnet.
  final GetZeroTrustDeviceSubnetCapacity? capacity,

  /// An optional description of the subnet.
  final String? comment,

  /// Timestamp of when the resource was created.
  final String? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final String? deletedAt,

  /// The UUID of the subnet.
  final String? id,

  /// If `true`, this is the default subnet for the account. There can only be one default subnet per account.
  final bool? isDefaultNetwork,

  /// A user-friendly name for the subnet.
  final String? name,

  /// The private IPv4 or IPv6 range defining the subnet, in CIDR notation.
  final String? network,

  /// The UUID of the subnet.
  final String? subnetId,

  /// The type of subnet.
  /// Available values: "cloudflare*source", "initial*resolved_ip", "warp".
  final String? subnetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'capacity': ?capacity?.toMap(),
      'comment': ?comment,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'id': ?id,
      'isDefaultNetwork': ?isDefaultNetwork,
      'name': ?name,
      'network': ?network,
      'subnetId': ?subnetId,
      'subnetType': ?subnetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      capacity: pulumi.decodeNullableObject(
        map['capacity'],
        GetZeroTrustDeviceSubnetCapacity.fromMap,
      ),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeOptional(map['deletedAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefaultNetwork: pulumi.decodeOptional(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      subnetType: pulumi.decodeOptional(map['subnetType'], pulumi.decodeString),
    );
  }
}
