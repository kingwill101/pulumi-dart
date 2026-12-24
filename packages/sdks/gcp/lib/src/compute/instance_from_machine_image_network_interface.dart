// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_from_machine_image_network_interface_access_config.dart';
import 'instance_from_machine_image_network_interface_alias_ip_range.dart';
import 'instance_from_machine_image_network_interface_alias_ipv6_range.dart';
import 'instance_from_machine_image_network_interface_ipv6_access_config.dart';

class const InstanceFromMachineImageNetworkInterface({
  /// Access configurations, i.e. IPs via which this instance can be accessed via the Internet.
  final pulumi.Input<
    List<InstanceFromMachineImageNetworkInterfaceAccessConfig>?
  >?
  accessConfigs,

  /// An array of alias IP ranges for this network interface.
  final pulumi.Input<
    List<InstanceFromMachineImageNetworkInterfaceAliasIpRange>?
  >?
  aliasIpRanges,

  /// An array of IPv6 alias IP ranges for this network interface.
  final pulumi.Input<
    List<InstanceFromMachineImageNetworkInterfaceAliasIpv6Range>?
  >?
  aliasIpv6Ranges,

  /// If true, DNS resolution will be enabled over this interface. Only valid with network_attachment.
  final pulumi.Input<bool?>? enableVpcScopedDns,

  /// Indicates whether igmp query is enabled on the network interface or not. If enabled, also indicates the version of IGMP supported.
  final pulumi.Input<String?>? igmpQuery,

  /// The prefix length of the primary internal IPv6 range.
  final pulumi.Input<int?>? internalIpv6PrefixLength,

  /// An array of IPv6 access configurations for this interface. Currently, only one IPv6 access config, DIRECT_IPV6, is supported. If there is no ipv6AccessConfig specified, then this instance will have no external IPv6 Internet access.
  final pulumi.Input<
    List<InstanceFromMachineImageNetworkInterfaceIpv6AccessConfig>?
  >?
  ipv6AccessConfigs,

  /// One of EXTERNAL, INTERNAL to indicate whether the IP can be accessed from the Internet. This field is always inherited from its subnetwork.
  final pulumi.Input<String?>? ipv6AccessType,

  /// An IPv6 internal network address for this network interface. If not specified, Google Cloud will automatically assign an internal IPv6 address from the instance's subnetwork.
  final pulumi.Input<String?>? ipv6Address,

  /// MAC address assigned to this network interface.
  final pulumi.Input<String?>? macAddress,

  /// A unique name for the resource, required by GCE.
  /// Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name or selfLink of the network attached to this interface.
  final pulumi.Input<String?>? network,

  /// The URL of the network attachment that this interface should connect to in the following format: projects/{projectNumber}/regions/{region_name}/networkAttachments/{network_attachment_name}.
  final pulumi.Input<String?>? networkAttachment,

  /// The private IP address assigned to the instance.
  final pulumi.Input<String?>? networkIp,

  /// The type of vNIC to be used on this interface. Possible values:GVNIC, VIRTIO_NET, IDPF, MRDMA, IRDMA and IDPF
  final pulumi.Input<String?>? nicType,

  /// Name of the parent network interface of a dynamic network interface.
  final pulumi.Input<String?>? parentNicName,

  /// The networking queue count that's specified by users for the network interface. Both Rx and Tx queues will be set to this number. It will be empty if not specified.
  final pulumi.Input<int?>? queueCount,

  /// A full or partial URL to a security policy to add to this instance. If this field is set to an empty string it will remove the associated security policy.
  final pulumi.Input<String?>? securityPolicy,

  /// Producer Service's Service class Id for the region of this network interface. Can only be used with network_attachment. It is not possible to use on its own; however, networkAttachment can be used without service_class_id.
  final pulumi.Input<String?>? serviceClassId,

  /// The stack type for this network interface to identify whether the IPv6 feature is enabled or not. If not specified, IPV4_ONLY will be used.
  final pulumi.Input<String?>? stackType,

  /// The name or selfLink of the subnetwork attached to this interface.
  final pulumi.Input<String?>? subnetwork,

  /// The project in which the subnetwork belongs.
  final pulumi.Input<String?>? subnetworkProject,

  /// VLAN tag of a dynamic network interface, must be an integer in the range from 2 to 255 inclusively.
  final pulumi.Input<int?>? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromMachineImageNetworkInterfaceAccessConfig>,
            List<Map<String, dynamic>>
          >(
            accessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromMachineImageNetworkInterfaceAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aliasIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromMachineImageNetworkInterfaceAliasIpRange>,
            List<Map<String, dynamic>>
          >(
            aliasIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromMachineImageNetworkInterfaceAliasIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aliasIpv6Ranges':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromMachineImageNetworkInterfaceAliasIpv6Range>,
            List<Map<String, dynamic>>
          >(
            aliasIpv6Ranges,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromMachineImageNetworkInterfaceAliasIpv6Range,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableVpcScopedDns': ?enableVpcScopedDns,
      'igmpQuery': ?igmpQuery,
      'internalIpv6PrefixLength': ?internalIpv6PrefixLength,
      'ipv6AccessConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromMachineImageNetworkInterfaceIpv6AccessConfig>,
            List<Map<String, dynamic>>
          >(
            ipv6AccessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromMachineImageNetworkInterfaceIpv6AccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6AccessType': ?ipv6AccessType,
      'ipv6Address': ?ipv6Address,
      'macAddress': ?macAddress,
      'name': ?name,
      'network': ?network,
      'networkAttachment': ?networkAttachment,
      'networkIp': ?networkIp,
      'nicType': ?nicType,
      'parentNicName': ?parentNicName,
      'queueCount': ?queueCount,
      'securityPolicy': ?securityPolicy,
      'serviceClassId': ?serviceClassId,
      'stackType': ?stackType,
      'subnetwork': ?subnetwork,
      'subnetworkProject': ?subnetworkProject,
      'vlan': ?vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfigs: pulumi.decodeOptionalInput(
        map['accessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromMachineImageNetworkInterfaceAccessConfig.fromMap,
        ),
      ),
      aliasIpRanges: pulumi.decodeOptionalInput(
        map['aliasIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromMachineImageNetworkInterfaceAliasIpRange.fromMap,
        ),
      ),
      aliasIpv6Ranges: pulumi.decodeOptionalInput(
        map['aliasIpv6Ranges'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromMachineImageNetworkInterfaceAliasIpv6Range.fromMap,
        ),
      ),
      enableVpcScopedDns: pulumi.decodeOptionalInput(
        map['enableVpcScopedDns'],
        pulumi.decodeBool,
      ),
      igmpQuery: pulumi.decodeOptionalInput(
        map['igmpQuery'],
        pulumi.decodeString,
      ),
      internalIpv6PrefixLength: pulumi.decodeOptionalInput(
        map['internalIpv6PrefixLength'],
        pulumi.decodeInt,
      ),
      ipv6AccessConfigs: pulumi.decodeOptionalInput(
        map['ipv6AccessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromMachineImageNetworkInterfaceIpv6AccessConfig.fromMap,
        ),
      ),
      ipv6AccessType: pulumi.decodeOptionalInput(
        map['ipv6AccessType'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkAttachment: pulumi.decodeOptionalInput(
        map['networkAttachment'],
        pulumi.decodeString,
      ),
      networkIp: pulumi.decodeOptionalInput(
        map['networkIp'],
        pulumi.decodeString,
      ),
      nicType: pulumi.decodeOptionalInput(map['nicType'], pulumi.decodeString),
      parentNicName: pulumi.decodeOptionalInput(
        map['parentNicName'],
        pulumi.decodeString,
      ),
      queueCount: pulumi.decodeOptionalInput(
        map['queueCount'],
        pulumi.decodeInt,
      ),
      securityPolicy: pulumi.decodeOptionalInput(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      serviceClassId: pulumi.decodeOptionalInput(
        map['serviceClassId'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeOptionalInput(
        map['stackType'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      subnetworkProject: pulumi.decodeOptionalInput(
        map['subnetworkProject'],
        pulumi.decodeString,
      ),
      vlan: pulumi.decodeOptionalInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
