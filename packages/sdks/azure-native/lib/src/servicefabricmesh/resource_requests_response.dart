// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This type describes the requested resources for a given container. It describes the least amount of resources required for the container. A container can consume more than requested resources up to the specified limits before being restarted. Currently, the requested resources are treated as limits.
class const ResourceRequestsResponse({
  /// Requested number of CPU cores. At present, only full cores are supported.
  required final pulumi.Input<double> cpu,

  /// The memory request in GB for this container.
  required final pulumi.Input<double> memoryInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': cpu, 'memoryInGB': memoryInGB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      memoryInGB: pulumi.decodeInput(map['memoryInGB'], pulumi.decodeNumber),
    );
  }
}
