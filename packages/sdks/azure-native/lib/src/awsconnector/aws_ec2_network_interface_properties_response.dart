// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_tracking_specification_response.dart';
import 'instance_ipv6_address_ec2_network_interface_response.dart';
import 'ipv4_prefix_specification_response.dart';
import 'ipv6_prefix_specification_response.dart';
import 'private_ip_address_specification_response.dart';
import 'tag_response.dart';

/// Definition of awsEc2NetworkInterface
class const AwsEc2NetworkInterfacePropertiesResponse({
  /// Property connectionTrackingSpecification
  final pulumi.Input<ConnectionTrackingSpecificationResponse?>?
  connectionTrackingSpecification,

  /// A description for the network interface.
  final pulumi.Input<String?>? description,

  /// If you have instances or ENIs that rely on the IPv6 address not changing, to avoid disrupting traffic to instances or ENIs, you can enable a primary IPv6 address. Enable this option to automatically assign an IPv6 associated with the ENI attached to your instance to be the primary IPv6 address. When you enable an IPv6 address to be a primary IPv6, you cannot disable it. Traffic will be routed to the primary IPv6 address until the instance is terminated or the ENI is detached. If you have multiple IPv6 addresses associated with an ENI and you enable a primary IPv6 address, the first IPv6 address associated with the ENI becomes the primary IPv6 address.
  final pulumi.Input<bool?>? enablePrimaryIpv6,

  /// A list of security group IDs associated with this network interface.
  final pulumi.Input<List<String>?>? groupSet,

  /// Network interface id.
  final pulumi.Input<String?>? id,

  /// Indicates the type of network interface.
  final pulumi.Input<String?>? interfaceType,

  /// The number of IPv4 prefixes to assign to a network interface. When you specify a number of IPv4 prefixes, Amazon EC2 selects these prefixes from your existing subnet CIDR reservations, if available, or from free spaces in the subnet. By default, these will be /28 prefixes. You can't specify a count of IPv4 prefixes if you've specified one of the following: specific IPv4 prefixes, specific private IPv4 addresses, or a count of private IPv4 addresses.
  final pulumi.Input<int?>? ipv4PrefixCount,

  /// Assigns a list of IPv4 prefixes to the network interface. If you want EC2 to automatically assign IPv4 prefixes, use the Ipv4PrefixCount property and do not specify this property. Presently, only /28 prefixes are supported. You can't specify IPv4 prefixes if you've specified one of the following: a count of IPv4 prefixes, specific private IPv4 addresses, or a count of private IPv4 addresses.
  final pulumi.Input<List<Ipv4PrefixSpecificationResponse>?>? ipv4Prefixes,

  /// The number of IPv6 addresses to assign to a network interface. Amazon EC2 automatically selects the IPv6 addresses from the subnet range. To specify specific IPv6 addresses, use the Ipv6Addresses property and don't specify this property.
  final pulumi.Input<int?>? ipv6AddressCount,

  /// One or more specific IPv6 addresses from the IPv6 CIDR block range of your subnet to associate with the network interface. If you're specifying a number of IPv6 addresses, use the Ipv6AddressCount property and don't specify this property.
  final pulumi.Input<List<InstanceIpv6AddressEc2NetworkInterfaceResponse>?>?
  ipv6Addresses,

  /// The number of IPv6 prefixes to assign to a network interface. When you specify a number of IPv6 prefixes, Amazon EC2 selects these prefixes from your existing subnet CIDR reservations, if available, or from free spaces in the subnet. By default, these will be /80 prefixes. You can't specify a count of IPv6 prefixes if you've specified one of the following: specific IPv6 prefixes, specific IPv6 addresses, or a count of IPv6 addresses.
  final pulumi.Input<int?>? ipv6PrefixCount,

  /// Assigns a list of IPv6 prefixes to the network interface. If you want EC2 to automatically assign IPv6 prefixes, use the Ipv6PrefixCount property and do not specify this property. Presently, only /80 prefixes are supported. You can't specify IPv6 prefixes if you've specified one of the following: a count of IPv6 prefixes, specific IPv6 addresses, or a count of IPv6 addresses.
  final pulumi.Input<List<Ipv6PrefixSpecificationResponse>?>? ipv6Prefixes,

  /// The primary IPv6 address
  final pulumi.Input<String?>? primaryIpv6Address,

  /// Returns the primary private IP address of the network interface.
  final pulumi.Input<String?>? primaryPrivateIpAddress,

  /// Assigns a single private IP address to the network interface, which is used as the primary private IP address. If you want to specify multiple private IP address, use the PrivateIpAddresses property.
  final pulumi.Input<String?>? privateIpAddress,

  /// Assigns a list of private IP addresses to the network interface. You can specify a primary private IP address by setting the value of the Primary property to true in the PrivateIpAddressSpecification property. If you want EC2 to automatically assign private IP addresses, use the SecondaryPrivateIpAddressCount property and do not specify this property.
  final pulumi.Input<List<PrivateIpAddressSpecificationResponse>?>?
  privateIpAddresses,

  /// The number of secondary private IPv4 addresses to assign to a network interface. When you specify a number of secondary IPv4 addresses, Amazon EC2 selects these IP addresses within the subnet's IPv4 CIDR range. You can't specify this option and specify more than one private IP address using privateIpAddresses
  final pulumi.Input<int?>? secondaryPrivateIpAddressCount,

  /// Returns the secondary private IP addresses of the network interface.
  final pulumi.Input<List<String>?>? secondaryPrivateIpAddresses,

  /// Indicates whether traffic to or from the instance is validated.
  final pulumi.Input<bool?>? sourceDestCheck,

  /// The ID of the subnet to associate with the network interface.
  final pulumi.Input<String?>? subnetId,

  /// An arbitrary set of tags (key-value pairs) for this network interface.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The ID of the VPC
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionTrackingSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionTrackingSpecificationResponse,
            Map<String, dynamic>
          >(connectionTrackingSpecification, (value) => value.toMap()),
      'description': ?description,
      'enablePrimaryIpv6': ?enablePrimaryIpv6,
      'groupSet': ?groupSet,
      'id': ?id,
      'interfaceType': ?interfaceType,
      'ipv4PrefixCount': ?ipv4PrefixCount,
      'ipv4Prefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Ipv4PrefixSpecificationResponse>,
            List<Map<String, dynamic>>
          >(
            ipv4Prefixes,
            (value) =>
                pulumi.Input.encodeList<
                  Ipv4PrefixSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6AddressCount': ?ipv6AddressCount,
      'ipv6Addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceIpv6AddressEc2NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            ipv6Addresses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceIpv6AddressEc2NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6PrefixCount': ?ipv6PrefixCount,
      'ipv6Prefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Ipv6PrefixSpecificationResponse>,
            List<Map<String, dynamic>>
          >(
            ipv6Prefixes,
            (value) =>
                pulumi.Input.encodeList<
                  Ipv6PrefixSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryIpv6Address': ?primaryIpv6Address,
      'primaryPrivateIpAddress': ?primaryPrivateIpAddress,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateIpAddressSpecificationResponse>,
            List<Map<String, dynamic>>
          >(
            privateIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateIpAddressSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryPrivateIpAddressCount': ?secondaryPrivateIpAddressCount,
      'secondaryPrivateIpAddresses': ?secondaryPrivateIpAddresses,
      'sourceDestCheck': ?sourceDestCheck,
      'subnetId': ?subnetId,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionTrackingSpecification: pulumi.decodeOptionalObjectInput(
        map['connectionTrackingSpecification'],
        ConnectionTrackingSpecificationResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enablePrimaryIpv6: pulumi.decodeOptionalInput(
        map['enablePrimaryIpv6'],
        pulumi.decodeBool,
      ),
      groupSet: pulumi.decodeOptionalInput(
        map['groupSet'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interfaceType: pulumi.decodeOptionalInput(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      ipv4PrefixCount: pulumi.decodeOptionalInput(
        map['ipv4PrefixCount'],
        pulumi.decodeInt,
      ),
      ipv4Prefixes: pulumi.decodeOptionalInput(
        map['ipv4Prefixes'],
        (value) => pulumi.decodeObjectList(
          value,
          Ipv4PrefixSpecificationResponse.fromMap,
        ),
      ),
      ipv6AddressCount: pulumi.decodeOptionalInput(
        map['ipv6AddressCount'],
        pulumi.decodeInt,
      ),
      ipv6Addresses: pulumi.decodeOptionalInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceIpv6AddressEc2NetworkInterfaceResponse.fromMap,
        ),
      ),
      ipv6PrefixCount: pulumi.decodeOptionalInput(
        map['ipv6PrefixCount'],
        pulumi.decodeInt,
      ),
      ipv6Prefixes: pulumi.decodeOptionalInput(
        map['ipv6Prefixes'],
        (value) => pulumi.decodeObjectList(
          value,
          Ipv6PrefixSpecificationResponse.fromMap,
        ),
      ),
      primaryIpv6Address: pulumi.decodeOptionalInput(
        map['primaryIpv6Address'],
        pulumi.decodeString,
      ),
      primaryPrivateIpAddress: pulumi.decodeOptionalInput(
        map['primaryPrivateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateIpAddressSpecificationResponse.fromMap,
        ),
      ),
      secondaryPrivateIpAddressCount: pulumi.decodeOptionalInput(
        map['secondaryPrivateIpAddressCount'],
        pulumi.decodeInt,
      ),
      secondaryPrivateIpAddresses: pulumi.decodeOptionalInput(
        map['secondaryPrivateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceDestCheck: pulumi.decodeOptionalInput(
        map['sourceDestCheck'],
        pulumi.decodeBool,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
