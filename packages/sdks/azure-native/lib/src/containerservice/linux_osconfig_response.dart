// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sysctl_config_response.dart';

/// OS configurations of Linux agent nodes. See [AKS custom node configuration](https://docs.microsoft.com/azure/aks/custom-node-configuration) for more details.
class const LinuxOSConfigResponse({
  /// The size in MB of a swap file that will be created on each node.
  final pulumi.Input<int?>? swapFileSizeMB,

  /// Sysctl settings for Linux agent nodes.
  final pulumi.Input<SysctlConfigResponse?>? sysctls,

  /// Whether the kernel should make aggressive use of memory compaction to make more hugepages available. Valid values are 'always', 'defer', 'defer+madvise', 'madvise' and 'never'. The default is 'madvise'. For more information see [Transparent Hugepages](https://www.kernel.org/doc/html/latest/admin-guide/mm/transhuge.html#admin-guide-transhuge).
  final pulumi.Input<String?>? transparentHugePageDefrag,

  /// Whether transparent hugepages are enabled. Valid values are 'always', 'madvise', and 'never'. The default is 'always'. For more information see [Transparent Hugepages](https://www.kernel.org/doc/html/latest/admin-guide/mm/transhuge.html#admin-guide-transhuge).
  final pulumi.Input<String?>? transparentHugePageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'swapFileSizeMB': ?swapFileSizeMB,
      'sysctls':
          ?pulumi.Input.mapOptionalInputValue<
            SysctlConfigResponse,
            Map<String, dynamic>
          >(sysctls, (value) => value.toMap()),
      'transparentHugePageDefrag': ?transparentHugePageDefrag,
      'transparentHugePageEnabled': ?transparentHugePageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      swapFileSizeMB: pulumi.decodeOptionalInput(
        map['swapFileSizeMB'],
        pulumi.decodeInt,
      ),
      sysctls: pulumi.decodeOptionalObjectInput(
        map['sysctls'],
        SysctlConfigResponse.fromMap,
      ),
      transparentHugePageDefrag: pulumi.decodeOptionalInput(
        map['transparentHugePageDefrag'],
        pulumi.decodeString,
      ),
      transparentHugePageEnabled: pulumi.decodeOptionalInput(
        map['transparentHugePageEnabled'],
        pulumi.decodeString,
      ),
    );
  }
}
