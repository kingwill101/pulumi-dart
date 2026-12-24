// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A service with basic scaling will create an instance when the application receives a request. The instance will be turned down when the app becomes idle. Basic scaling is ideal for work that is intermittent or driven by user activity.
class const BasicScalingResponseAppengineV1beta({
  /// Duration of time after the last request that an instance must wait before the instance is shut down.
  required final pulumi.Input<String> idleTimeout,

  /// Maximum number of instances to create for this version.
  required final pulumi.Input<int> maxInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleTimeout': idleTimeout,
      'maxInstances': maxInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleTimeout: pulumi.decodeInput(map['idleTimeout'], pulumi.decodeString),
      maxInstances: pulumi.decodeInput(map['maxInstances'], pulumi.decodeInt),
    );
  }
}
