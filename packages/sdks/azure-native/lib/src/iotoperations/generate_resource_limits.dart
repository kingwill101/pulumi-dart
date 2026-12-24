// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GenerateResourceLimits properties
class GenerateResourceLimits {
  /// The toggle to enable/disable cpu resource limits.
  final pulumi.Input<dynamic>? cpu;

  /// Creates a new [GenerateResourceLimits].
  /// [cpu] The toggle to enable/disable cpu resource limits.
  new({pulumi.Input<dynamic>? cpu})
    : cpu = cpu ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cpu: pulumi.decodeOptionalInput(map['cpu'], (value) => value));
  }
}
