// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute infrastructure Resource
class const ComputeResourceResponse({
  /// Memory in GB
  required final pulumi.Input<double> memoryInGB,

  /// Processor count
  required final pulumi.Input<int> processorCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memoryInGB': memoryInGB,
      'processorCount': processorCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memoryInGB: pulumi.decodeInput(map['memoryInGB'], pulumi.decodeNumber),
      processorCount: pulumi.decodeInput(
        map['processorCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
