// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Job resource request payload
class JobResourceRequestsResponse {
  /// CPU allocated to each job execution instance.
  final pulumi.Input<String?>? cpu;

  /// Memory allocated to each job execution instance.
  final pulumi.Input<String?>? memory;

  /// Creates a new [JobResourceRequestsResponse].
  /// [cpu] CPU allocated to each job execution instance.
  /// [memory] Memory allocated to each job execution instance.
  new({pulumi.Input<String?>? cpu, pulumi.Input<String?>? memory})
    : cpu = cpu ?? pulumi.Input.fromValue('1'),
      memory = memory ?? pulumi.Input.fromValue('2Gi');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu, 'memory': ?memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
    );
  }
}
