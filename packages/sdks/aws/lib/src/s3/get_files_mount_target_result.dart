// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFilesMountTarget.
class const GetFilesMountTargetResult({
  /// Availability Zone ID.
  final String? availabilityZoneId,

  /// File system ID.
  final String? fileSystemId,
  final String? id,

  /// IPv4 address.
  final String? ipv4Address,

  /// IPv6 address.
  final String? ipv6Address,

  /// Network interface ID.
  final String? networkInterfaceId,

  /// AWS account ID of the owner.
  final String? ownerId,
  final String? region,

  /// Security group IDs.
  final List<String>? securityGroups,

  /// Mount target status.
  final String? status,

  /// Status message.
  final String? statusMessage,

  /// Subnet ID.
  final String? subnetId,

  /// VPC ID.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneId': ?availabilityZoneId,
      'fileSystemId': ?fileSystemId,
      'id': ?id,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
      'networkInterfaceId': ?networkInterfaceId,
      'ownerId': ?ownerId,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'subnetId': ?subnetId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptional(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv4Address: pulumi.decodeOptional(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptional(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptional(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
