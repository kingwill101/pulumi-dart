// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_auto_resize_config.dart';
import 'vmware_control_plane_vsphere_config.dart';

/// Specifies control plane node config for the VMware user cluster.
class const VmwareControlPlaneNodeConfig({
  /// AutoResizeConfig provides auto resizing configurations.
  final pulumi.Input<VmwareAutoResizeConfig?>? autoResizeConfig,

  /// The number of CPUs for each admin cluster node that serve as control planes for this VMware user cluster. (default: 4 CPUs)
  final pulumi.Input<String?>? cpus,

  /// The megabytes of memory for each admin cluster node that serves as a control plane for this VMware user cluster (default: 8192 MB memory).
  final pulumi.Input<String?>? memory,

  /// The number of control plane nodes for this VMware user cluster. (default: 1 replica).
  final pulumi.Input<String?>? replicas,

  /// Vsphere-specific config.
  final pulumi.Input<VmwareControlPlaneVsphereConfig?>? vsphereConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResizeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareAutoResizeConfig,
            Map<String, dynamic>
          >(autoResizeConfig, (value) => value.toMap()),
      'cpus': ?cpus,
      'memory': ?memory,
      'replicas': ?replicas,
      'vsphereConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareControlPlaneVsphereConfig,
            Map<String, dynamic>
          >(vsphereConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResizeConfig: pulumi.decodeOptionalObjectInput(
        map['autoResizeConfig'],
        VmwareAutoResizeConfig.fromMap,
      ),
      cpus: pulumi.decodeOptionalInput(map['cpus'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        pulumi.decodeString,
      ),
      vsphereConfig: pulumi.decodeOptionalObjectInput(
        map['vsphereConfig'],
        VmwareControlPlaneVsphereConfig.fromMap,
      ),
    );
  }
}
