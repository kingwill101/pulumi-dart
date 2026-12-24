// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a linear sequence of buckets that all have the same width (except overflow and underflow). Each bucket represents a constant absolute uncertainty on the specific value in the bucket.There are num_finite_buckets + 2 (= N) buckets. Bucket i has the following boundaries:Upper bound (0 &lt;= i &lt; N-1): offset + (width * i).Lower bound (1 &lt;= i &lt; N): offset + (width * (i - 1)).
class const Linear({
  /// Must be greater than 0.
  final pulumi.Input<int?>? numFiniteBuckets,

  /// Lower bound of the first bucket.
  final pulumi.Input<double?>? offset,

  /// Must be greater than 0.
  final pulumi.Input<double?>? width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numFiniteBuckets': ?numFiniteBuckets,
      'offset': ?offset,
      'width': ?width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numFiniteBuckets: pulumi.decodeOptionalInput(
        map['numFiniteBuckets'],
        pulumi.decodeInt,
      ),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeNumber),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeNumber),
    );
  }
}
