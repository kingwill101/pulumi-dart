// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterDefaultNodePoolKubeletConfig({
  /// Specifies the allow list of unsafe sysctls command or patterns (ending in `*`).
  final pulumi.Input<List<String>?>? allowedUnsafeSysctls,

  /// Specifies the maximum number of container log files that can be present for a container. Must be at least 2.
  final pulumi.Input<int?>? containerLogMaxFiles,
  final pulumi.Input<int?>? containerLogMaxLine,

  /// Specifies the maximum size (e.g. 10MB) of container log file before it is rotated.
  final pulumi.Input<int?>? containerLogMaxSizeMb,

  /// Is CPU CFS quota enforcement for containers enabled? Defaults to `true`.
  final pulumi.Input<bool?>? cpuCfsQuotaEnabled,

  /// Specifies the CPU CFS quota period value.
  final pulumi.Input<String?>? cpuCfsQuotaPeriod,

  /// Specifies the CPU Manager policy to use. Possible values are `none` and `static`,.
  final pulumi.Input<String?>? cpuManagerPolicy,

  /// Specifies the percent of disk usage above which image garbage collection is always run. Must be between `0` and `100`.
  final pulumi.Input<int?>? imageGcHighThreshold,

  /// Specifies the percent of disk usage lower than which image garbage collection is never run. Must be between `0` and `100`.
  final pulumi.Input<int?>? imageGcLowThreshold,

  /// Specifies the maximum number of processes per pod.
  final pulumi.Input<int?>? podMaxPid,

  /// Specifies the Topology Manager policy to use. Possible values are `none`, `best-effort`, `restricted` or `single-numa-node`.
  final pulumi.Input<String?>? topologyManagerPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedUnsafeSysctls': ?allowedUnsafeSysctls,
      'containerLogMaxFiles': ?containerLogMaxFiles,
      'containerLogMaxLine': ?containerLogMaxLine,
      'containerLogMaxSizeMb': ?containerLogMaxSizeMb,
      'cpuCfsQuotaEnabled': ?cpuCfsQuotaEnabled,
      'cpuCfsQuotaPeriod': ?cpuCfsQuotaPeriod,
      'cpuManagerPolicy': ?cpuManagerPolicy,
      'imageGcHighThreshold': ?imageGcHighThreshold,
      'imageGcLowThreshold': ?imageGcLowThreshold,
      'podMaxPid': ?podMaxPid,
      'topologyManagerPolicy': ?topologyManagerPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedUnsafeSysctls: pulumi.decodeOptionalInput(
        map['allowedUnsafeSysctls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerLogMaxFiles: pulumi.decodeOptionalInput(
        map['containerLogMaxFiles'],
        pulumi.decodeInt,
      ),
      containerLogMaxLine: pulumi.decodeOptionalInput(
        map['containerLogMaxLine'],
        pulumi.decodeInt,
      ),
      containerLogMaxSizeMb: pulumi.decodeOptionalInput(
        map['containerLogMaxSizeMb'],
        pulumi.decodeInt,
      ),
      cpuCfsQuotaEnabled: pulumi.decodeOptionalInput(
        map['cpuCfsQuotaEnabled'],
        pulumi.decodeBool,
      ),
      cpuCfsQuotaPeriod: pulumi.decodeOptionalInput(
        map['cpuCfsQuotaPeriod'],
        pulumi.decodeString,
      ),
      cpuManagerPolicy: pulumi.decodeOptionalInput(
        map['cpuManagerPolicy'],
        pulumi.decodeString,
      ),
      imageGcHighThreshold: pulumi.decodeOptionalInput(
        map['imageGcHighThreshold'],
        pulumi.decodeInt,
      ),
      imageGcLowThreshold: pulumi.decodeOptionalInput(
        map['imageGcLowThreshold'],
        pulumi.decodeInt,
      ),
      podMaxPid: pulumi.decodeOptionalInput(map['podMaxPid'], pulumi.decodeInt),
      topologyManagerPolicy: pulumi.decodeOptionalInput(
        map['topologyManagerPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
