// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_subnet_capacity.dart';

/// Input properties used for looking up and filtering ZeroTrustDeviceSubnet resources.
class const ZeroTrustDeviceSubnetState({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// IP capacity information for the subnet.
  final pulumi.Input<ZeroTrustDeviceSubnetCapacity?>? capacity,

  /// An optional description of the subnet.
  final pulumi.Input<String?>? comment,

  /// Timestamp of when the resource was created.
  final pulumi.Input<String?>? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final pulumi.Input<String?>? deletedAt,

  /// If `true`, this is the default subnet for the account. There can only be one default subnet per account.
  final pulumi.Input<bool?>? isDefaultNetwork,

  /// A user-friendly name for the subnet.
  final pulumi.Input<String?>? name,

  /// The private IPv4 or IPv6 range defining the subnet, in CIDR notation.
  final pulumi.Input<String?>? network,

  /// The type of subnet.
  /// Available values: "cloudflare*source", "initial*resolved_ip", "warp".
  final pulumi.Input<String?>? subnetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDeviceSubnetCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'comment': ?comment,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'isDefaultNetwork': ?isDefaultNetwork,
      'name': ?name,
      'network': ?network,
      'subnetType': ?subnetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        ZeroTrustDeviceSubnetCapacity.fromMap,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deletedAt: pulumi.decodeOptionalInput(
        map['deletedAt'],
        pulumi.decodeString,
      ),
      isDefaultNetwork: pulumi.decodeOptionalInput(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      subnetType: pulumi.decodeOptionalInput(
        map['subnetType'],
        pulumi.decodeString,
      ),
    );
  }
}
