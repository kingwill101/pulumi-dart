// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Autoscale defines the autoscaling policy of a worker pool.
class const GoogleDevtoolsRemotebuildexecutionAdminV1alphaAutoscaleResponse({
  /// The maximal number of workers. Must be equal to or greater than min_size.
  required final pulumi.Input<String> maxSize,

  /// The minimal number of workers. Must be greater than 0.
  required final pulumi.Input<String> minSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxSize': maxSize, 'minSize': minSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxSize: pulumi.decodeInput(map['maxSize'], pulumi.decodeString),
      minSize: pulumi.decodeInput(map['minSize'], pulumi.decodeString),
    );
  }
}
