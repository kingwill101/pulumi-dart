// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Node kubelet configs.
class const NodeKubeletConfigResponseContainerV1beta1({
  /// Enable CPU CFS quota enforcement for containers that specify CPU limits. This option is enabled by default which makes kubelet use CFS quota (https://www.kernel.org/doc/Documentation/scheduler/sched-bwc.txt) to enforce container CPU limits. Otherwise, CPU limits will not be enforced at all. Disable this option to mitigate CPU throttling problems while still having your pods to be in Guaranteed QoS class by specifying the CPU limits. The default value is 'true' if unspecified.
  required final pulumi.Input<bool> cpuCfsQuota,

  /// Set the CPU CFS quota period value 'cpu.cfs_period_us'. The string must be a sequence of decimal numbers, each with optional fraction and a unit suffix, such as "300ms". Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h". The value must be a positive duration.
  required final pulumi.Input<String> cpuCfsQuotaPeriod,

  /// Control the CPU management policy on the node. See https://kubernetes.io/docs/tasks/administer-cluster/cpu-management-policies/ The following values are allowed. * "none": the default, which represents the existing scheduling behavior. * "static": allows pods with certain resource characteristics to be granted increased CPU affinity and exclusivity on the node. The default value is 'none' if unspecified.
  required final pulumi.Input<String> cpuManagerPolicy,

  /// Enable or disable Kubelet read only port.
  required final pulumi.Input<bool> insecureKubeletReadonlyPortEnabled,

  /// Set the Pod PID limits. See https://kubernetes.io/docs/concepts/policy/pid-limiting/#pod-pid-limits Controls the maximum number of processes allowed to run in a pod. The value must be greater than or equal to 1024 and less than 4194304.
  required final pulumi.Input<String> podPidsLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCfsQuota': cpuCfsQuota,
      'cpuCfsQuotaPeriod': cpuCfsQuotaPeriod,
      'cpuManagerPolicy': cpuManagerPolicy,
      'insecureKubeletReadonlyPortEnabled': insecureKubeletReadonlyPortEnabled,
      'podPidsLimit': podPidsLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCfsQuota: pulumi.decodeInput(map['cpuCfsQuota'], pulumi.decodeBool),
      cpuCfsQuotaPeriod: pulumi.decodeInput(
        map['cpuCfsQuotaPeriod'],
        pulumi.decodeString,
      ),
      cpuManagerPolicy: pulumi.decodeInput(
        map['cpuManagerPolicy'],
        pulumi.decodeString,
      ),
      insecureKubeletReadonlyPortEnabled: pulumi.decodeInput(
        map['insecureKubeletReadonlyPortEnabled'],
        pulumi.decodeBool,
      ),
      podPidsLimit: pulumi.decodeInput(
        map['podPidsLimit'],
        pulumi.decodeString,
      ),
    );
  }
}
