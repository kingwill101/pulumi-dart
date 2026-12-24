// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePerformanceConfigFixedIops({
  /// The number of IOPS to provision for the instance.
  /// maxIops must be in multiple of 1000.
  final pulumi.Input<int?>? maxIops,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxIops': ?maxIops};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxIops: pulumi.decodeOptionalInput(map['maxIops'], pulumi.decodeInt),
    );
  }
}
