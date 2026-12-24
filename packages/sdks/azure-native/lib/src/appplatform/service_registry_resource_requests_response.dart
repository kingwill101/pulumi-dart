// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource request payload of Service Registry
class const ServiceRegistryResourceRequestsResponse({
  /// Cpu allocated to each Service Registry instance
  required final pulumi.Input<String> cpu,

  /// Instance count of the Service Registry
  required final pulumi.Input<int> instanceCount,

  /// Memory allocated to each Service Registry instance
  required final pulumi.Input<String> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'instanceCount': instanceCount,
      'memory': memory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeString),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
    );
  }
}
