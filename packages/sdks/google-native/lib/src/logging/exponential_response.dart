// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies an exponential sequence of buckets that have a width that is proportional to the value of the lower bound. Each bucket represents a constant relative uncertainty on a specific value in the bucket.There are num_finite_buckets + 2 (= N) buckets. Bucket i has the following boundaries:Upper bound (0 &lt;= i &lt; N-1): scale * (growth_factor ^ i).Lower bound (1 &lt;= i &lt; N): scale * (growth_factor ^ (i - 1)).
class const ExponentialResponse({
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
