// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_template_network_interface_connection_tracking_specification.dart';
import 'launch_template_network_interface_ena_srd_specification.dart';

class const LaunchTemplateNetworkInterface({
  /// Associate a Carrier IP address with `eth0` for a new network interface. Use this option when you launch an instance in a Wavelength Zone and want to associate a Carrier IP address with the network interface. Boolean value, can be left unset.
  final pulumi.Input<String?>? associateCarrierIpAddress,

  /// Associate a public IP address with the network interface. Boolean value, can be left unset.
  final pulumi.Input<String?>? associatePublicIpAddress,

  /// The Connection Tracking Configuration for the network interface. See [Amazon EC2 security group connection tracking](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-connection-tracking.html#connection-tracking-timeouts)
  final pulumi.Input<
    LaunchTemplateNetworkInterfaceConnectionTrackingSpecification?
  >?
  connectionTrackingSpecification,

  /// Whether the network interface should be destroyed on instance termination.
  final pulumi.Input<String?>? deleteOnTermination,

  /// Description of the network interface.
  final pulumi.Input<String?>? description,

  /// The integer index of the network interface attachment.
  final pulumi.Input<int?>? deviceIndex,

  /// The number of ENA queues to be created with the instance. Requires an instance type and operating system that support [ENA queue configuration](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ena-queues.html).
  final pulumi.Input<int?>? enaQueueCount,

  /// Configuration for Elastic Network Adapter (ENA) Express settings. Applies to network interfaces that use the [ena Express](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/enhanced-networking-ena-express.html) feature. See details below.
  final pulumi.Input<LaunchTemplateNetworkInterfaceEnaSrdSpecification?>?
  enaSrdSpecification,

  /// The type of network interface. To create an Elastic Fabric Adapter (EFA), specify `efa`.
  final pulumi.Input<String?>? interfaceType,

  /// The number of secondary private IPv4 addresses to assign to a network interface. Conflicts with `ipv4Addresses`
  final pulumi.Input<int?>? ipv4AddressCount,

  /// One or more private IPv4 addresses to associate. Conflicts with `ipv4AddressCount`
  final pulumi.Input<List<String>?>? ipv4Addresses,

  /// The number of IPv4 prefixes to be automatically assigned to the network interface. Conflicts with `ipv4Prefixes`
  final pulumi.Input<int?>? ipv4PrefixCount,

  /// One or more IPv4 prefixes to be assigned to the network interface. Conflicts with `ipv4PrefixCount`
  final pulumi.Input<List<String>?>? ipv4Prefixes,

  /// The number of IPv6 addresses to assign to a network interface. Conflicts with `ipv6Addresses`
  final pulumi.Input<int?>? ipv6AddressCount,

  /// One or more specific IPv6 addresses from the IPv6 CIDR block range of your subnet. Conflicts with `ipv6AddressCount`
  final pulumi.Input<List<String>?>? ipv6Addresses,

  /// The number of IPv6 prefixes to be automatically assigned to the network interface. Conflicts with `ipv6Prefixes`
  final pulumi.Input<int?>? ipv6PrefixCount,

  /// One or more IPv6 prefixes to be assigned to the network interface. Conflicts with `ipv6PrefixCount`
  final pulumi.Input<List<String>?>? ipv6Prefixes,

  /// The index of the network card. Some instance types support multiple network cards. The primary network interface must be assigned to network card index 0. The default is network card index 0.
  final pulumi.Input<int?>? networkCardIndex,

  /// The ID of the network interface to attach.
  final pulumi.Input<String?>? networkInterfaceId,

  /// Whether the first IPv6 GUA will be made the primary IPv6 address.
  final pulumi.Input<String?>? primaryIpv6,

  /// The primary private IPv4 address.
  final pulumi.Input<String?>? privateIpAddress,

  /// A list of security group IDs to associate.
  final pulumi.Input<List<String>?>? securityGroups,

  /// The VPC Subnet ID to associate.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associateCarrierIpAddress': ?associateCarrierIpAddress,
      'associatePublicIpAddress': ?associatePublicIpAddress,
      'connectionTrackingSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateNetworkInterfaceConnectionTrackingSpecification,
            Map<String, dynamic>
          >(connectionTrackingSpecification, (value) => value.toMap()),
      'deleteOnTermination': ?deleteOnTermination,
      'description': ?description,
      'deviceIndex': ?deviceIndex,
      'enaQueueCount': ?enaQueueCount,
      'enaSrdSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateNetworkInterfaceEnaSrdSpecification,
            Map<String, dynamic>
          >(enaSrdSpecification, (value) => value.toMap()),
      'interfaceType': ?interfaceType,
      'ipv4AddressCount': ?ipv4AddressCount,
      'ipv4Addresses': ?ipv4Addresses,
      'ipv4PrefixCount': ?ipv4PrefixCount,
      'ipv4Prefixes': ?ipv4Prefixes,
      'ipv6AddressCount': ?ipv6AddressCount,
      'ipv6Addresses': ?ipv6Addresses,
      'ipv6PrefixCount': ?ipv6PrefixCount,
      'ipv6Prefixes': ?ipv6Prefixes,
      'networkCardIndex': ?networkCardIndex,
      'networkInterfaceId': ?networkInterfaceId,
      'primaryIpv6': ?primaryIpv6,
      'privateIpAddress': ?privateIpAddress,
      'securityGroups': ?securityGroups,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associateCarrierIpAddress: pulumi.decodeOptionalInput(
        map['associateCarrierIpAddress'],
        pulumi.decodeString,
      ),
      associatePublicIpAddress: pulumi.decodeOptionalInput(
        map['associatePublicIpAddress'],
        pulumi.decodeString,
      ),
      connectionTrackingSpecification: pulumi.decodeOptionalObjectInput(
        map['connectionTrackingSpecification'],
        LaunchTemplateNetworkInterfaceConnectionTrackingSpecification.fromMap,
      ),
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceIndex: pulumi.decodeOptionalInput(
        map['deviceIndex'],
        pulumi.decodeInt,
      ),
      enaQueueCount: pulumi.decodeOptionalInput(
        map['enaQueueCount'],
        pulumi.decodeInt,
      ),
      enaSrdSpecification: pulumi.decodeOptionalObjectInput(
        map['enaSrdSpecification'],
        LaunchTemplateNetworkInterfaceEnaSrdSpecification.fromMap,
      ),
      interfaceType: pulumi.decodeOptionalInput(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      ipv4AddressCount: pulumi.decodeOptionalInput(
        map['ipv4AddressCount'],
        pulumi.decodeInt,
      ),
      ipv4Addresses: pulumi.decodeOptionalInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv4PrefixCount: pulumi.decodeOptionalInput(
        map['ipv4PrefixCount'],
        pulumi.decodeInt,
      ),
      ipv4Prefixes: pulumi.decodeOptionalInput(
        map['ipv4Prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6AddressCount: pulumi.decodeOptionalInput(
        map['ipv6AddressCount'],
        pulumi.decodeInt,
      ),
      ipv6Addresses: pulumi.decodeOptionalInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6PrefixCount: pulumi.decodeOptionalInput(
        map['ipv6PrefixCount'],
        pulumi.decodeInt,
      ),
      ipv6Prefixes: pulumi.decodeOptionalInput(
        map['ipv6Prefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkCardIndex: pulumi.decodeOptionalInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      primaryIpv6: pulumi.decodeOptionalInput(
        map['primaryIpv6'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
