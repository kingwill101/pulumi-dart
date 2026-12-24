// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GenerateResourceLimits properties
class GenerateResourceLimitsResponse {
  /// The toggle to enable/disable cpu resource limits.
  final pulumi.Input<String?>? cpu;

  /// Creates a new [GenerateResourceLimitsResponse].
  /// [cpu] The toggle to enable/disable cpu resource limits.
  new({pulumi.Input<String?>? cpu})
    : cpu = cpu ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
    );
  }
}
