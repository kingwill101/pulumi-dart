// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMountTarget.
class const GetMountTargetResult({
  final String? accessPointId,

  /// The unique and consistent identifier of the Availability Zone (AZ) that the mount target resides in.
  final String? availabilityZoneId,

  /// The name of the Availability Zone (AZ) that the mount target resides in.
  final String? availabilityZoneName,

  /// DNS name for the EFS file system.
  final String? dnsName,

  /// ARN of the file system for which the mount target is intended.
  final String? fileSystemArn,
  final String? fileSystemId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Address at which the file system may be mounted via the mount target.
  final String? ipAddress,

  /// IP address type for the mount target.
  final String? ipAddressType,

  /// IPv6 address at which the file system may be mounted via the mount target.
  final String? ipv6Address,

  /// The DNS name for the given subnet/AZ per [documented convention](http://docs.aws.amazon.com/efs/latest/ug/mounting-fs-mount-cmd-dns-name.html).
  final String? mountTargetDnsName,
  final String? mountTargetId,

  /// The ID of the network interface that Amazon EFS created when it created the mount target.
  final String? networkInterfaceId,

  /// AWS account ID that owns the resource.
  final String? ownerId,
  final String? region,

  /// List of VPC security group IDs attached to the mount target.
  final List<String>? securityGroups,

  /// ID of the mount target's subnet.
  final String? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointId': ?accessPointId,
      'availabilityZoneId': ?availabilityZoneId,
      'availabilityZoneName': ?availabilityZoneName,
      'dnsName': ?dnsName,
      'fileSystemArn': ?fileSystemArn,
      'fileSystemId': ?fileSystemId,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'ipAddressType': ?ipAddressType,
      'ipv6Address': ?ipv6Address,
      'mountTargetDnsName': ?mountTargetDnsName,
      'mountTargetId': ?mountTargetId,
      'networkInterfaceId': ?networkInterfaceId,
      'ownerId': ?ownerId,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointId: pulumi.decodeOptional(
        map['accessPointId'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availabilityZoneName: pulumi.decodeOptional(
        map['availabilityZoneName'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      fileSystemArn: pulumi.decodeOptional(
        map['fileSystemArn'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptional(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      ipAddressType: pulumi.decodeOptional(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptional(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      mountTargetDnsName: pulumi.decodeOptional(
        map['mountTargetDnsName'],
        pulumi.decodeString,
      ),
      mountTargetId: pulumi.decodeOptional(
        map['mountTargetId'],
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
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
    );
  }
}
