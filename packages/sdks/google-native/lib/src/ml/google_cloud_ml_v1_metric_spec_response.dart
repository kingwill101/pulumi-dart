// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MetricSpec contains the specifications to use to calculate the desired nodes count when autoscaling is enabled.
class const GoogleCloudMlV1MetricSpecResponse({
  /// metric name.
  required final pulumi.Input<String> name,

  /// Target specifies the target value for the given metric; once real metric deviates from the threshold by a certain percentage, the node count changes.
  required final pulumi.Input<int> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeInt),
    );
  }
}
