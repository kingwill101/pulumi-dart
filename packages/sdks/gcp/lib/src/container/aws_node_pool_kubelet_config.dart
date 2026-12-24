// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AwsNodePoolKubeletConfig({
  /// Whether or not to enable CPU CFS quota. Defaults to true.
  final pulumi.Input<bool?>? cpuCfsQuota,

  /// Optional. The CPU CFS quota period to use for the node. Defaults to "100ms".
  final pulumi.Input<String?>? cpuCfsQuotaPeriod,

  /// The CpuManagerPolicy to use for the node. Defaults to "none".
  final pulumi.Input<String?>? cpuManagerPolicy,

  /// Optional. The maximum number of PIDs in each pod running on the node. The limit scales automatically based on underlying machine size if left unset.
  final pulumi.Input<int?>? podPidsLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCfsQuota': ?cpuCfsQuota,
      'cpuCfsQuotaPeriod': ?cpuCfsQuotaPeriod,
      'cpuManagerPolicy': ?cpuManagerPolicy,
      'podPidsLimit': ?podPidsLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCfsQuota: pulumi.decodeOptionalInput(
        map['cpuCfsQuota'],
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
      podPidsLimit: pulumi.decodeOptionalInput(
        map['podPidsLimit'],
        pulumi.decodeInt,
      ),
    );
  }
}
