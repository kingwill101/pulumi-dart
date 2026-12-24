// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_taint_response.dart';
import 'vmware_vsphere_config_response.dart';

/// Parameters that describe the configuration of all nodes within a given node pool.
class const VmwareNodeConfigResponse({
  /// VMware disk size to be used during creation.
  required final pulumi.Input<String> bootDiskSizeGb,

  /// The number of CPUs for each node in the node pool.
  required final pulumi.Input<String> cpus,

  /// Allow node pool traffic to be load balanced. Only works for clusters with MetalLB load balancers.
  required final pulumi.Input<bool> enableLoadBalancer,

  /// The OS image name in vCenter, only valid when using Windows.
  required final pulumi.Input<String> image,

  /// The OS image to be used for each node in a node pool. Currently `cos`, `ubuntu`, `ubuntu_containerd` and `windows` are supported.
  required final pulumi.Input<String> imageType,

  /// The map of Kubernetes labels (key/value pairs) to be applied to each node. These will added in addition to any default label(s) that Kubernetes may apply to the node. In case of conflict in label keys, the applied set may differ depending on the Kubernetes version -- it's best to assume the behavior is undefined and conflicts should be avoided. For more information, including usage and the valid values, see: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/
  required final pulumi.Input<Map<String, String>> labels,

  /// The megabytes of memory for each node in the node pool.
  required final pulumi.Input<String> memoryMb,

  /// The number of nodes in the node pool.
  required final pulumi.Input<String> replicas,

  /// The initial taints assigned to nodes of this node pool.
  required final pulumi.Input<List<NodeTaintResponse>> taints,

  /// Specifies the vSphere config for node pool.
  required final pulumi.Input<VmwareVsphereConfigResponse> vsphereConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskSizeGb': bootDiskSizeGb,
      'cpus': cpus,
      'enableLoadBalancer': enableLoadBalancer,
      'image': image,
      'imageType': imageType,
      'labels': labels,
      'memoryMb': memoryMb,
      'replicas': replicas,
      'taints':
          pulumi.Input.mapInputValue<
            List<NodeTaintResponse>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  NodeTaintResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vsphereConfig':
          pulumi.Input.mapInputValue<
            VmwareVsphereConfigResponse,
            Map<String, dynamic>
          >(vsphereConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskSizeGb: pulumi.decodeInput(
        map['bootDiskSizeGb'],
        pulumi.decodeString,
      ),
      cpus: pulumi.decodeInput(map['cpus'], pulumi.decodeString),
      enableLoadBalancer: pulumi.decodeInput(
        map['enableLoadBalancer'],
        pulumi.decodeBool,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      memoryMb: pulumi.decodeInput(map['memoryMb'], pulumi.decodeString),
      replicas: pulumi.decodeInput(map['replicas'], pulumi.decodeString),
      taints: pulumi.decodeInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, NodeTaintResponse.fromMap),
      ),
      vsphereConfig: pulumi.decodeObjectInput(
        map['vsphereConfig'],
        VmwareVsphereConfigResponse.fromMap,
      ),
    );
  }
}
