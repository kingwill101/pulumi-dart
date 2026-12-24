// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_auto_resize_config_response.dart';
import 'vmware_control_plane_vsphere_config_response.dart';

/// Specifies control plane node config for the VMware user cluster.
class const VmwareControlPlaneNodeConfigResponse({
  /// AutoResizeConfig provides auto resizing configurations.
  required final pulumi.Input<VmwareAutoResizeConfigResponse> autoResizeConfig,

  /// The number of CPUs for each admin cluster node that serve as control planes for this VMware user cluster. (default: 4 CPUs)
  required final pulumi.Input<String> cpus,

  /// The megabytes of memory for each admin cluster node that serves as a control plane for this VMware user cluster (default: 8192 MB memory).
  required final pulumi.Input<String> memory,

  /// The number of control plane nodes for this VMware user cluster. (default: 1 replica).
  required final pulumi.Input<String> replicas,

  /// Vsphere-specific config.
  required final pulumi.Input<VmwareControlPlaneVsphereConfigResponse>
  vsphereConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResizeConfig':
          pulumi.Input.mapInputValue<
            VmwareAutoResizeConfigResponse,
            Map<String, dynamic>
          >(autoResizeConfig, (value) => value.toMap()),
      'cpus': cpus,
      'memory': memory,
      'replicas': replicas,
      'vsphereConfig':
          pulumi.Input.mapInputValue<
            VmwareControlPlaneVsphereConfigResponse,
            Map<String, dynamic>
          >(vsphereConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResizeConfig: pulumi.decodeObjectInput(
        map['autoResizeConfig'],
        VmwareAutoResizeConfigResponse.fromMap,
      ),
      cpus: pulumi.decodeInput(map['cpus'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
      replicas: pulumi.decodeInput(map['replicas'], pulumi.decodeString),
      vsphereConfig: pulumi.decodeObjectInput(
        map['vsphereConfig'],
        VmwareControlPlaneVsphereConfigResponse.fromMap,
      ),
    );
  }
}
