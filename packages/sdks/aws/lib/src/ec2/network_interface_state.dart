// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_attachment.dart';
import 'network_interface_connection_tracking_specification.dart';
import 'network_interface_ena_srd_specification.dart';

/// Input properties used for looking up and filtering NetworkInterface resources.
class const NetworkInterfaceState({
  /// ARN of the network interface.
  final pulumi.Input<String?>? arn,

  /// Configuration block to define the attachment of the ENI. See `attachment` Block below for more details!
  final pulumi.Input<List<NetworkInterfaceAttachment>?>? attachments,

  /// Configures the [connection tracking timeouts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-connection-tracking.html#connection-tracking-timeouts) for the network interface. See `connectionTrackingSpecification` Block below for more details.
  final pulumi.Input<NetworkInterfaceConnectionTrackingSpecification?>?
  connectionTrackingSpecification,

  /// Description for the network interface.
  final pulumi.Input<String?>? description,

  /// Configures ENA Express for the network interface. The ENI must be attached to an instance to configure ENA Express. See `enaSrdSpecification` Block below for more details.
  final pulumi.Input<NetworkInterfaceEnaSrdSpecification?>? enaSrdSpecification,

  /// Enables assigning a primary IPv6 Global Unicast Address (GUA) to the network interface (ENI) in dual-stack or IPv6-only subnets. This ensures the instance attached to the ENI retains a consistent IPv6 address. Once enabled, the first IPv6 GUA becomes the primary IPv6 address and cannot be disabled. The primary IPv6 address remains assigned until the instance is terminated or the ENI is detached. Enabling and subsequent disabling forces recreation of the ENI.
  final pulumi.Input<bool?>? enablePrimaryIpv6,

  /// Type of network interface to create. Set to `efa` for Elastic Fabric Adapter. Changing `interfaceType` will cause the resource to be destroyed and re-created.
  final pulumi.Input<String?>? interfaceType,

  /// Number of IPv4 prefixes that AWS automatically assigns to the network interface.
  final pulumi.Input<int?>? ipv4PrefixCount,

  /// One or more IPv4 prefixes assigned to the network interface.
  final pulumi.Input<List<String>?>? ipv4Prefixes,

  /// Number of IPv6 addresses to assign to a network interface. You can't use this option if specifying specific `ipv6Addresses`. If your subnet has the AssignIpv6AddressOnCreation attribute set to `true`, you can specify `0` to override this setting.
  final pulumi.Input<int?>? ipv6AddressCount,

  /// Whether `ipv6AddressList` is allowed and controls the IPs to assign to the ENI and `ipv6Addresses` and `ipv6AddressCount` become read-only. Default is `false`.
  final pulumi.Input<bool?>? ipv6AddressListEnabled,

  /// List of private IPs to assign to the ENI in sequential order.
  final pulumi.Input<List<String>?>? ipv6AddressLists,

  /// One or more specific IPv6 addresses from the IPv6 CIDR block range of your subnet. Addresses are assigned without regard to order. You can't use this option if you're specifying `ipv6AddressCount`.
  final pulumi.Input<List<String>?>? ipv6Addresses,

  /// Number of IPv6 prefixes that AWS automatically assigns to the network interface.
  final pulumi.Input<int?>? ipv6PrefixCount,

  /// One or more IPv6 prefixes assigned to the network interface.
  final pulumi.Input<List<String>?>? ipv6Prefixes,

  /// MAC address of the network interface.
  final pulumi.Input<String?>? macAddress,

  /// ARN of the Outpost.
  final pulumi.Input<String?>? outpostArn,

  /// AWS account ID of the owner of the network interface.
  final pulumi.Input<String?>? ownerId,

  /// Private DNS name of the network interface (IPv4).
  final pulumi.Input<String?>? privateDnsName,

  /// Primary private IP address of the network interface within the subnet.
  final pulumi.Input<String?>? privateIp,

  /// Whether `privateIpList` is allowed and controls the IPs to assign to the ENI and `privateIps` and `privateIpsCount` become read-only. Default is `false`.
  final pulumi.Input<bool?>? privateIpListEnabled,

  /// List of private IPs to assign to the ENI in sequential order. Requires setting `privateIpListEnabled` to `true`.
  final pulumi.Input<List<String>?>? privateIpLists,

  /// List of private IPs to assign to the ENI without regard to order.
  final pulumi.Input<List<String>?>? privateIps,

  /// Number of secondary private IPs to assign to the ENI. The total number of private IPs will be 1 + `privateIpsCount`, as a primary private IP will be assigned to an ENI by default.
  final pulumi.Input<int?>? privateIpsCount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of security group IDs to assign to the ENI.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Whether to enable source destination checking for the ENI. Default true.
  final pulumi.Input<bool?>? sourceDestCheck,

  /// Subnet ID to create the ENI in.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? subnetId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachments':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceAttachment>,
            List<Map<String, dynamic>>
          >(
            attachments,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionTrackingSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceConnectionTrackingSpecification,
            Map<String, dynamic>
          >(connectionTrackingSpecification, (value) => value.toMap()),
      'description': ?description,
      'enaSrdSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceEnaSrdSpecification,
            Map<String, dynamic>
          >(enaSrdSpecification, (value) => value.toMap()),
      'enablePrimaryIpv6': ?enablePrimaryIpv6,
      'interfaceType': ?interfaceType,
      'ipv4PrefixCount': ?ipv4PrefixCount,
      'ipv4Prefixes': ?ipv4Prefixes,
      'ipv6AddressCount': ?ipv6AddressCount,
      'ipv6AddressListEnabled': ?ipv6AddressListEnabled,
      'ipv6AddressLists': ?ipv6AddressLists,
      'ipv6Addresses': ?ipv6Addresses,
      'ipv6PrefixCount': ?ipv6PrefixCount,
      'ipv6Prefixes': ?ipv6Prefixes,
      'macAddress': ?macAddress,
      'outpostArn': ?outpostArn,
      'ownerId': ?ownerId,
      'privateDnsName': ?privateDnsName,
      'privateIp': ?privateIp,
      'privateIpListEnabled': ?privateIpListEnabled,
      'privateIpLists': ?privateIpLists,
      'privateIps': ?privateIps,
      'privateIpsCount': ?privateIpsCount,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'sourceDestCheck': ?sourceDestCheck,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attachments: pulumi.decodeOptionalInput(
        map['attachments'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceAttachment.fromMap),
      ),
      connectionTrackingSpecification: pulumi.decodeOptionalObjectInput(
        map['connectionTrackingSpecification'],
        NetworkInterfaceConnectionTrackingSpecification.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enaSrdSpecification: pulumi.decodeOptionalObjectInput(
        map['enaSrdSpecification'],
        NetworkInterfaceEnaSrdSpecification.fromMap,
      ),
      enablePrimaryIpv6: pulumi.decodeOptionalInput(
        map['enablePrimaryIpv6'],
        pulumi.decodeBool,
      ),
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6AddressCount: pulumi.decodeOptionalInput(
        map['ipv6AddressCount'],
        pulumi.decodeInt,
      ),
      ipv6AddressListEnabled: pulumi.decodeOptionalInput(
        map['ipv6AddressListEnabled'],
        pulumi.decodeBool,
      ),
      ipv6AddressLists: pulumi.decodeOptionalInput(
        map['ipv6AddressLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      privateDnsName: pulumi.decodeOptionalInput(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
      privateIpListEnabled: pulumi.decodeOptionalInput(
        map['privateIpListEnabled'],
        pulumi.decodeBool,
      ),
      privateIpLists: pulumi.decodeOptionalInput(
        map['privateIpLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateIps: pulumi.decodeOptionalInput(
        map['privateIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateIpsCount: pulumi.decodeOptionalInput(
        map['privateIpsCount'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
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
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
