// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Build service agent pool size properties
class const BuildServiceAgentPoolSizePropertiesResponse({
  /// The cpu property of build service agent pool size
  required final pulumi.Input<String> cpu,

  /// The memory property of build service agent pool size
  required final pulumi.Input<String> memory,

  /// The name of build service agent pool size
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': cpu, 'memory': memory, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
