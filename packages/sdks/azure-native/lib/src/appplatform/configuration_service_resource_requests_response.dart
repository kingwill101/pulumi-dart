// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource request payload of Application Configuration Service
class const ConfigurationServiceResourceRequestsResponse({
  /// Cpu allocated to each Application Configuration Service instance
  required final pulumi.Input<String> cpu,

  /// Instance count of the Application Configuration Service
  required final pulumi.Input<int> instanceCount,

  /// Memory allocated to each Application Configuration Service instance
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
