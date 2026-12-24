// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource quantity for required CPU and Memory of Dev Tool Portal
class const DevToolPortalResourceRequestsResponse({
  /// Cpu quantity allocated to each Dev Tool Portal instance. 1 core can be represented by 1 or 1000m
  required final pulumi.Input<String> cpu,

  /// Desired instance count of Dev Tool Portal.
  required final pulumi.Input<int> instanceCount,

  /// Memory quantity allocated to each Dev Tool Portal instance. 1 GB can be represented by 1Gi or 1024Mi.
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
