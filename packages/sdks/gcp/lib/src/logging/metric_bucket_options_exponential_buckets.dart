// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricBucketOptionsExponentialBuckets({
  /// Must be greater than 1.
  required final pulumi.Input<double> growthFactor,

  /// Must be greater than 0.
  required final pulumi.Input<int> numFiniteBuckets,

  /// Must be greater than 0.
  required final pulumi.Input<double> scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'growthFactor': growthFactor,
      'numFiniteBuckets': numFiniteBuckets,
      'scale': scale,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      growthFactor: pulumi.decodeInput(
        map['growthFactor'],
        pulumi.decodeNumber,
      ),
      numFiniteBuckets: pulumi.decodeInput(
        map['numFiniteBuckets'],
        pulumi.decodeInt,
      ),
      scale: pulumi.decodeInput(map['scale'], pulumi.decodeNumber),
    );
  }
}
