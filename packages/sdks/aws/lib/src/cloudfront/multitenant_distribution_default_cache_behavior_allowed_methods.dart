// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionDefaultCacheBehaviorAllowedMethods({
  /// Controls whether CloudFront caches the response to requests using the specified HTTP methods.
  required final pulumi.Input<List<String>> cachedMethods,
  required final pulumi.Input<List<String>> items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cachedMethods': cachedMethods, 'items': items};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachedMethods: pulumi.decodeInput(
        map['cachedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
