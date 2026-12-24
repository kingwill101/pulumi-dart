// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Used to specify integer faceting options.
class const IntegerFacetingOptionsResponse({
  /// Buckets for given integer values should be in strictly ascending order. For example, if values supplied are (1,5,10,100), the following facet buckets will be formed {&lt;1, [1,5), [5-10), [10-100), &gt;=100}.
  required final pulumi.Input<List<String>> integerBuckets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'integerBuckets': integerBuckets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integerBuckets: pulumi.decodeInput(
        map['integerBuckets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
