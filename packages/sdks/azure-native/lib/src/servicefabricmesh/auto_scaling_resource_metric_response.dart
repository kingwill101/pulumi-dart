// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the resource that is used for triggering auto scaling.
class const AutoScalingResourceMetricResponse({
  /// Enumerates the metrics that are used for triggering auto scaling.
  /// Expected value is 'Resource'.
  required final pulumi.Input<String> kind,

  /// Name of the resource.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
