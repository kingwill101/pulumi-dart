// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricBucketOptionsExplicitBuckets({
  /// The values must be monotonically increasing.
  required final pulumi.Input<List<double>> bounds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bounds': bounds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bounds: pulumi.decodeInput(
        map['bounds'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
