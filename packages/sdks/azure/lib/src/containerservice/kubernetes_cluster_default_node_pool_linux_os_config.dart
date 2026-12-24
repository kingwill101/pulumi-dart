// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_default_node_pool_linux_os_config_sysctl_config.dart';

class const KubernetesClusterDefaultNodePoolLinuxOsConfig({
  /// Specifies the size of the swap file on each node in MB.
  final pulumi.Input<int?>? swapFileSizeMb,

  /// A `sysctlConfig` block as defined below.
  final pulumi.Input<
    KubernetesClusterDefaultNodePoolLinuxOsConfigSysctlConfig?
  >?
  sysctlConfig,

  /// Specifies the Transparent Huge Page configuration. Possible values are `always`, `madvise` and `never`.
  final pulumi.Input<String?>? transparentHugePage,

  /// specifies the defrag configuration for Transparent Huge Page. Possible values are `always`, `defer`, `defer+madvise`, `madvise` and `never`.
  final pulumi.Input<String?>? transparentHugePageDefrag,
  final pulumi.Input<String?>? transparentHugePageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'swapFileSizeMb': ?swapFileSizeMb,
      'sysctlConfig':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterDefaultNodePoolLinuxOsConfigSysctlConfig,
            Map<String, dynamic>
          >(sysctlConfig, (value) => value.toMap()),
      'transparentHugePage': ?transparentHugePage,
      'transparentHugePageDefrag': ?transparentHugePageDefrag,
      'transparentHugePageEnabled': ?transparentHugePageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      swapFileSizeMb: pulumi.decodeOptionalInput(
        map['swapFileSizeMb'],
        pulumi.decodeInt,
      ),
      sysctlConfig: pulumi.decodeOptionalObjectInput(
        map['sysctlConfig'],
        KubernetesClusterDefaultNodePoolLinuxOsConfigSysctlConfig.fromMap,
      ),
      transparentHugePage: pulumi.decodeOptionalInput(
        map['transparentHugePage'],
        pulumi.decodeString,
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
