// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WorkloadMetadataConfig defines the metadata configuration to expose to workloads on the node pool.
class const WorkloadMetadataConfigResponse({
  /// Mode is the configuration for how to expose metadata to workloads running on the node pool.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(mode: pulumi.decodeInput(map['mode'], pulumi.decodeString));
  }
}
