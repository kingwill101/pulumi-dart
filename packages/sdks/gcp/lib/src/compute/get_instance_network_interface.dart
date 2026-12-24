// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_network_interface_access_config.dart';
import 'get_instance_network_interface_alias_ip_range.dart';
import 'get_instance_network_interface_alias_ipv6_range.dart';
import 'get_instance_network_interface_ipv6_access_config.dart';

class const GetInstanceNetworkInterface({
  /// Access configurations, i.e. IPs via which this
  /// instance can be accessed via the Internet. Structure documented below.
  required final pulumi.Input<List<GetInstanceNetworkInterfaceAccessConfig>>
  accessConfigs,

  /// An array of alias IP ranges for this network interface. Structure documented below.
  required final pulumi.Input<List<GetInstanceNetworkInterfaceAliasIpRange>>
  aliasIpRanges,

  /// An array of IPv6 alias IP ranges for this network interface.
  required final pulumi.Input<List<GetInstanceNetworkInterfaceAliasIpv6Range>>
  aliasIpv6Ranges,

  /// If true, DNS resolution will be enabled over this interface. Only valid with `networkAttachment`.
  required final pulumi.Input<bool> enableVpcScopedDns,

  /// Indicates whether igmp query is enabled on the network interface or not. If enabled, also indicates the version of IGMP supported.
  required final pulumi.Input<String> igmpQuery,

  /// The prefix length of the primary internal IPv6 range.
  required final pulumi.Input<int> internalIpv6PrefixLength,

  /// An array of IPv6 access configurations for this interface. Currently, only one IPv6 access config, DIRECT_IPV6, is supported. If there is no ipv6AccessConfig specified, then this instance will have no external IPv6 Internet access.
  required final pulumi.Input<List<GetInstanceNetworkInterfaceIpv6AccessConfig>>
  ipv6AccessConfigs,

  /// One of EXTERNAL, INTERNAL to indicate whether the IP can be accessed from the Internet. This field is always inherited from its subnetwork.
  required final pulumi.Input<String> ipv6AccessType,

  /// An IPv6 internal network address for this network interface. If not specified, Google Cloud will automatically assign an internal IPv6 address from the instance's subnetwork.
  required final pulumi.Input<String> ipv6Address,

  /// MAC address assigned to this network interface.
  required final pulumi.Input<String> macAddress,

  /// The name of the instance. One of `name` or `selfLink` must be provided.
  required final pulumi.Input<String> name,

  /// The name or selfLink of the network attached to this interface.
  required final pulumi.Input<String> network,

  /// The URL of the network attachment to this interface.
  required final pulumi.Input<String> networkAttachment,

  /// The internal ip address of the instance, either manually or dynamically assigned.
  required final pulumi.Input<String> networkIp,

  /// The type of vNIC to be used on this interface. Possible values:GVNIC, VIRTIO_NET, IDPF, MRDMA, IRDMA and IDPF
  required final pulumi.Input<String> nicType,

  /// Name of the parent network interface of a dynamic network interface.
  required final pulumi.Input<String> parentNicName,

  /// The networking queue count that's specified by users for the network interface. Both Rx and Tx queues will be set to this number. It will be empty if not specified.
  required final pulumi.Input<int> queueCount,

  /// A full or partial URL to a security policy to add to this instance. If this field is set to an empty string it will remove the associated security policy.
  required final pulumi.Input<String> securityPolicy,

  /// Producer Service's Service class Id for the region of this network interface. Can only be used with `networkAttachment`. It is not possible to use on its own; however, `networkAttachment` can be used without `serviceClassId`.
  required final pulumi.Input<String> serviceClassId,

  /// The stack type for this network interface to identify whether the IPv6 feature is enabled or not. If not specified, IPV4_ONLY will be used.
  required final pulumi.Input<String> stackType,

  /// The name or selfLink of the subnetwork attached to this interface.
  required final pulumi.Input<String> subnetwork,

  /// The project in which the subnetwork belongs.
  required final pulumi.Input<String> subnetworkProject,

  /// VLAN tag of a dynamic network interface, must be an integer in the range from 2 to 255 inclusively.
  required final pulumi.Input<int> vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceNetworkInterfaceAccessConfig>,
            List<Map<String, dynamic>>
          >(
            accessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceNetworkInterfaceAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aliasIpRanges':
          pulumi.Input.mapInputValue<
            List<GetInstanceNetworkInterfaceAliasIpRange>,
            List<Map<String, dynamic>>
          >(
            aliasIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceNetworkInterfaceAliasIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aliasIpv6Ranges':
          pulumi.Input.mapInputValue<
            List<GetInstanceNetworkInterfaceAliasIpv6Range>,
            List<Map<String, dynamic>>
          >(
            aliasIpv6Ranges,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceNetworkInterfaceAliasIpv6Range,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableVpcScopedDns': enableVpcScopedDns,
      'igmpQuery': igmpQuery,
      'internalIpv6PrefixLength': internalIpv6PrefixLength,
      'ipv6AccessConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceNetworkInterfaceIpv6AccessConfig>,
            List<Map<String, dynamic>>
          >(
            ipv6AccessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceNetworkInterfaceIpv6AccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6AccessType': ipv6AccessType,
      'ipv6Address': ipv6Address,
      'macAddress': macAddress,
      'name': name,
      'network': network,
      'networkAttachment': networkAttachment,
      'networkIp': networkIp,
      'nicType': nicType,
      'parentNicName': parentNicName,
      'queueCount': queueCount,
      'securityPolicy': securityPolicy,
      'serviceClassId': serviceClassId,
      'stackType': stackType,
      'subnetwork': subnetwork,
      'subnetworkProject': subnetworkProject,
      'vlan': vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfigs: pulumi.decodeInput(
        map['accessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceNetworkInterfaceAccessConfig.fromMap,
        ),
      ),
      aliasIpRanges: pulumi.decodeInput(
        map['aliasIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceNetworkInterfaceAliasIpRange.fromMap,
        ),
      ),
      aliasIpv6Ranges: pulumi.decodeInput(
        map['aliasIpv6Ranges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceNetworkInterfaceAliasIpv6Range.fromMap,
        ),
      ),
      enableVpcScopedDns: pulumi.decodeInput(
        map['enableVpcScopedDns'],
        pulumi.decodeBool,
      ),
      igmpQuery: pulumi.decodeInput(map['igmpQuery'], pulumi.decodeString),
      internalIpv6PrefixLength: pulumi.decodeInput(
        map['internalIpv6PrefixLength'],
        pulumi.decodeInt,
      ),
      ipv6AccessConfigs: pulumi.decodeInput(
        map['ipv6AccessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceNetworkInterfaceIpv6AccessConfig.fromMap,
        ),
      ),
      ipv6AccessType: pulumi.decodeInput(
        map['ipv6AccessType'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkAttachment: pulumi.decodeInput(
        map['networkAttachment'],
        pulumi.decodeString,
      ),
      networkIp: pulumi.decodeInput(map['networkIp'], pulumi.decodeString),
      nicType: pulumi.decodeInput(map['nicType'], pulumi.decodeString),
      parentNicName: pulumi.decodeInput(
        map['parentNicName'],
        pulumi.decodeString,
      ),
      queueCount: pulumi.decodeInput(map['queueCount'], pulumi.decodeInt),
      securityPolicy: pulumi.decodeInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      serviceClassId: pulumi.decodeInput(
        map['serviceClassId'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeInput(map['stackType'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      subnetworkProject: pulumi.decodeInput(
        map['subnetworkProject'],
        pulumi.decodeString,
      ),
      vlan: pulumi.decodeInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
