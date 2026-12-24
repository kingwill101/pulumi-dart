// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kubernetes role compute resource
class const KubernetesRoleComputeResponse({
  /// Memory in bytes
  required final pulumi.Input<double> memoryInBytes,

  /// Processor count
  required final pulumi.Input<int> processorCount,

  /// VM profile
  required final pulumi.Input<String> vmProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memoryInBytes': memoryInBytes,
      'processorCount': processorCount,
      'vmProfile': vmProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memoryInBytes: pulumi.decodeInput(
        map['memoryInBytes'],
        pulumi.decodeNumber,
      ),
      processorCount: pulumi.decodeInput(
        map['processorCount'],
        pulumi.decodeInt,
      ),
      vmProfile: pulumi.decodeInput(map['vmProfile'], pulumi.decodeString),
    );
  }
}
