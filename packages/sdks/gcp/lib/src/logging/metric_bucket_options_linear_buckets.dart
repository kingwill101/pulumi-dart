// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricBucketOptionsLinearBuckets({
  /// Must be greater than 0.
  required final pulumi.Input<int> numFiniteBuckets,

  /// Lower bound of the first bucket.
  required final pulumi.Input<double> offset,

  /// Must be greater than 0.
  required final pulumi.Input<double> width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numFiniteBuckets': numFiniteBuckets,
      'offset': offset,
      'width': width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numFiniteBuckets: pulumi.decodeInput(
        map['numFiniteBuckets'],
        pulumi.decodeInt,
      ),
      offset: pulumi.decodeInput(map['offset'], pulumi.decodeNumber),
      width: pulumi.decodeInput(map['width'], pulumi.decodeNumber),
    );
  }
}
