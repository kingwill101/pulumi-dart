// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAddonsConfigLustreCsiDriverConfig({
  /// When set to true, this disables multi-NIC support for the Lustre CSI driver. By default, GKE enables multi-NIC support, which
  /// allows the Lustre CSI driver to automatically detect and configure all suitable network interfaces on a node to maximize I/O performance for demanding workloads.
  required final pulumi.Input<bool> disableMultiNic,

  /// If set to true, the Lustre CSI driver will initialize LNet (the virtual network layer for Lustre kernel module) using port 6988.
  /// This flag is required to workaround a port conflict with the gke-metadata-server on GKE nodes.
  required final pulumi.Input<bool> enableLegacyLustrePort,

  /// Whether the Lustre CSI driver is enabled for this cluster.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMultiNic': disableMultiNic,
      'enableLegacyLustrePort': enableLegacyLustrePort,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableMultiNic: pulumi.decodeInput(
        map['disableMultiNic'],
        pulumi.decodeBool,
      ),
      enableLegacyLustrePort: pulumi.decodeInput(
        map['enableLegacyLustrePort'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
