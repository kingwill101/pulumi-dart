// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_interface_association.dart';
import 'get_network_interface_attachment.dart';
import 'get_network_interface_ena_srd_specification.dart';
import 'get_network_interface_filter.dart';

/// Result data returned by getNetworkInterface.
class const GetNetworkInterfaceResult({
  /// ARN of the network interface.
  final String? arn,

  /// Association information for an Elastic IP address (IPv4) associated with the network interface. See association below.
  final List<GetNetworkInterfaceAssociation>? associations,

  /// Attachment of the ENI. See attachment below.
  final List<GetNetworkInterfaceAttachment>? attachments,

  /// Availability Zone.
  final String? availabilityZone,

  /// Description of the network interface.
  final String? description,

  /// ENA Express configuration for the network interface. See enaSrdSpecification below.
  final List<GetNetworkInterfaceEnaSrdSpecification>? enaSrdSpecifications,
  final List<GetNetworkInterfaceFilter>? filters,
  final String? id,

  /// Type of interface.
  final String? interfaceType,

  /// List of IPv6 addresses to assign to the ENI.
  final List<String>? ipv6Addresses,

  /// MAC address.
  final String? macAddress,

  /// ARN of the Outpost.
  final String? outpostArn,

  /// AWS account ID of the owner of the network interface.
  final String? ownerId,

  /// Private DNS name.
  final String? privateDnsName,

  /// Private IPv4 address of the network interface within the subnet.
  final String? privateIp,

  /// Private IPv4 addresses associated with the network interface.
  final List<String>? privateIps,
  final String? region,

  /// ID of the entity that launched the instance on your behalf.
  final String? requesterId,

  /// List of security groups for the network interface.
  final List<String>? securityGroups,

  /// ID of the subnet.
  final String? subnetId,

  /// Any tags assigned to the network interface.
  final Map<String, String>? tags,

  /// ID of the VPC.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associations': ?switch (associations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInterfaceAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'attachments': ?switch (attachments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInterfaceAttachment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'availabilityZone': ?availabilityZone,
      'description': ?description,
      'enaSrdSpecifications': ?switch (enaSrdSpecifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInterfaceEnaSrdSpecification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInterfaceFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'interfaceType': ?interfaceType,
      'ipv6Addresses': ?ipv6Addresses,
      'macAddress': ?macAddress,
      'outpostArn': ?outpostArn,
      'ownerId': ?ownerId,
      'privateDnsName': ?privateDnsName,
      'privateIp': ?privateIp,
      'privateIps': ?privateIps,
      'region': ?region,
      'requesterId': ?requesterId,
      'securityGroups': ?securityGroups,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associations: pulumi.decodeOptional(
        map['associations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInterfaceAssociation.fromMap,
        ),
      ),
      attachments: pulumi.decodeOptional(
        map['attachments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInterfaceAttachment.fromMap,
        ),
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enaSrdSpecifications: pulumi.decodeOptional(
        map['enaSrdSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInterfaceEnaSrdSpecification.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetNetworkInterfaceFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interfaceType: pulumi.decodeOptional(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      ipv6Addresses: pulumi.decodeOptional(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      macAddress: pulumi.decodeOptional(map['macAddress'], pulumi.decodeString),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      privateDnsName: pulumi.decodeOptional(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      privateIp: pulumi.decodeOptional(map['privateIp'], pulumi.decodeString),
      privateIps: pulumi.decodeOptional(
        map['privateIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requesterId: pulumi.decodeOptional(
        map['requesterId'],
        pulumi.decodeString,
      ),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
