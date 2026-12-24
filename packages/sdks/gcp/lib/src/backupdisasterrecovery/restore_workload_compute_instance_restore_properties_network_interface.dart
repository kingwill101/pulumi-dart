// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_workload_compute_instance_restore_properties_network_interface_access_config.dart';
import 'restore_workload_compute_instance_restore_properties_network_interface_alias_ip_range.dart';
import 'restore_workload_compute_instance_restore_properties_network_interface_ipv6_access_config.dart';

class const RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterface({
  /// Structure is documented below.
  final pulumi.Input<
    List<
      RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAccessConfig
    >?
  >?
  accessConfigs,

  /// Structure is documented below.
  final pulumi.Input<
    List<
      RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAliasIpRange
    >?
  >?
  aliasIpRanges,

  /// Optional. The prefix length of the primary internal IPv6 range.
  final pulumi.Input<int?>? internalIpv6PrefixLength,

  /// Optional. An IPv4 internal IP address to assign to the instance.
  final pulumi.Input<String?>? ipAddress,

  /// Structure is documented below.
  final pulumi.Input<
    List<
      RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceIpv6AccessConfig
    >?
  >?
  ipv6AccessConfigs,

  /// Possible values are: `UNSPECIFIED_IPV6_ACCESS_TYPE`, `INTERNAL`, `EXTERNAL`.
  final pulumi.Input<String?>? ipv6AccessType,

  /// Optional. An IPv6 internal network address for this network interface.
  final pulumi.Input<String?>? ipv6Address,

  /// Optional. URL of the VPC network resource for this instance.
  final pulumi.Input<String?>? network,

  /// (Optional)
  final pulumi.Input<String?>? networkAttachment,

  /// Possible values are: `NIC_TYPE_UNSPECIFIED`, `VIRTIO_NET`, `GVNIC`.
  final pulumi.Input<String?>? nicType,

  /// (Optional)
  final pulumi.Input<int?>? queueCount,

  /// Possible values are: `STACK_TYPE_UNSPECIFIED`, `IPV4_ONLY`, `IPV4_IPV6`.
  final pulumi.Input<String?>? stackType,

  /// Optional. The URL of the Subnetwork resource for this instance.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAccessConfig
            >,
            List<Map<String, dynamic>>
          >(
            accessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aliasIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAliasIpRange
            >,
            List<Map<String, dynamic>>
          >(
            aliasIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAliasIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalIpv6PrefixLength': ?internalIpv6PrefixLength,
      'ipAddress': ?ipAddress,
      'ipv6AccessConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceIpv6AccessConfig
            >,
            List<Map<String, dynamic>>
          >(
            ipv6AccessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceIpv6AccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6AccessType': ?ipv6AccessType,
      'ipv6Address': ?ipv6Address,
      'network': ?network,
      'networkAttachment': ?networkAttachment,
      'nicType': ?nicType,
      'queueCount': ?queueCount,
      'stackType': ?stackType,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfigs: pulumi.decodeOptionalInput(
        map['accessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAccessConfig
              .fromMap,
        ),
      ),
      aliasIpRanges: pulumi.decodeOptionalInput(
        map['aliasIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceAliasIpRange
              .fromMap,
        ),
      ),
      internalIpv6PrefixLength: pulumi.decodeOptionalInput(
        map['internalIpv6PrefixLength'],
        pulumi.decodeInt,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipv6AccessConfigs: pulumi.decodeOptionalInput(
        map['ipv6AccessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadComputeInstanceRestorePropertiesNetworkInterfaceIpv6AccessConfig
              .fromMap,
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
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      networkAttachment: pulumi.decodeOptionalInput(
        map['networkAttachment'],
        pulumi.decodeString,
      ),
      nicType: pulumi.decodeOptionalInput(map['nicType'], pulumi.decodeString),
      queueCount: pulumi.decodeOptionalInput(
        map['queueCount'],
        pulumi.decodeInt,
      ),
      stackType: pulumi.decodeOptionalInput(
        map['stackType'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
