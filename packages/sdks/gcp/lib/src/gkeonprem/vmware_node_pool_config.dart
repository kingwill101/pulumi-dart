// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_node_pool_config_taint.dart';
import 'vmware_node_pool_config_vsphere_config.dart';

class const VMwareNodePoolConfig({
  /// VMware disk size to be used during creation.
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// The number of CPUs for each node in the node pool.
  final pulumi.Input<int?>? cpus,

  /// Allow node pool traffic to be load balanced. Only works for clusters with
  /// MetalLB load balancers.
  final pulumi.Input<bool?>? enableLoadBalancer,

  /// The OS image name in vCenter, only valid when using Windows.
  final pulumi.Input<String?>? image,

  /// The OS image to be used for each node in a node pool.
  /// Currently `cos`, `cosCgv2`, `ubuntu`, `ubuntuCgv2`, `ubuntuContainerd` and `windows` are supported.
  required final pulumi.Input<String> imageType,

  /// The map of Kubernetes labels (key/value pairs) to be applied to each node.
  /// These will added in addition to any default label(s) that
  /// Kubernetes may apply to the node.
  /// In case of conflict in label keys, the applied set may differ depending on
  /// the Kubernetes version -- it's best to assume the behavior is undefined
  /// and conflicts should be avoided.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The megabytes of memory for each node in the node pool.
  final pulumi.Input<int?>? memoryMb,

  /// The number of nodes in the node pool.
  final pulumi.Input<int?>? replicas,

  /// The initial taints assigned to nodes of this node pool.
  /// Structure is documented below.
  final pulumi.Input<List<VMwareNodePoolConfigTaint>?>? taints,

  /// Specifies the vSphere config for node pool.
  /// Structure is documented below.
  final pulumi.Input<VMwareNodePoolConfigVsphereConfig?>? vsphereConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskSizeGb': ?bootDiskSizeGb,
      'cpus': ?cpus,
      'enableLoadBalancer': ?enableLoadBalancer,
      'image': ?image,
      'imageType': imageType,
      'labels': ?labels,
      'memoryMb': ?memoryMb,
      'replicas': ?replicas,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareNodePoolConfigTaint>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareNodePoolConfigTaint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vsphereConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareNodePoolConfigVsphereConfig,
            Map<String, dynamic>
          >(vsphereConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskSizeGb: pulumi.decodeOptionalInput(
        map['bootDiskSizeGb'],
        pulumi.decodeInt,
      ),
      cpus: pulumi.decodeOptionalInput(map['cpus'], pulumi.decodeInt),
      enableLoadBalancer: pulumi.decodeOptionalInput(
        map['enableLoadBalancer'],
        pulumi.decodeBool,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      memoryMb: pulumi.decodeOptionalInput(map['memoryMb'], pulumi.decodeInt),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) =>
            pulumi.decodeObjectList(value, VMwareNodePoolConfigTaint.fromMap),
      ),
      vsphereConfig: pulumi.decodeOptionalObjectInput(
        map['vsphereConfig'],
        VMwareNodePoolConfigVsphereConfig.fromMap,
      ),
    );
  }
}
