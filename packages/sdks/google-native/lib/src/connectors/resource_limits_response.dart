// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource limits defined for connection pods of a given connector type.
class const ResourceLimitsResponse({
  /// CPU limit.
  required final pulumi.Input<String> cpu,

  /// Memory limit.
  required final pulumi.Input<String> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': cpu, 'memory': memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
    );
  }
}
