// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StandardAppVersionBasicScaling({
  /// Duration of time after the last request that an instance must wait before the instance is shut down.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s". Defaults to 900s.
  final pulumi.Input<String?>? idleTimeout,

  /// Maximum number of instances to create for this version. Must be in the range [1.0, 200.0].
  required final pulumi.Input<int> maxInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleTimeout': ?idleTimeout,
      'maxInstances': maxInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleTimeout: pulumi.decodeOptionalInput(
        map['idleTimeout'],
        pulumi.decodeString,
      ),
      maxInstances: pulumi.decodeInput(map['maxInstances'], pulumi.decodeInt),
    );
  }
}
