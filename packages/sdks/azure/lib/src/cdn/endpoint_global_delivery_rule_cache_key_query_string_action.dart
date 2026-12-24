// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointGlobalDeliveryRuleCacheKeyQueryStringAction({
  /// The behavior of the cache key for query strings. Valid values are `Exclude`, `ExcludeAll`, `Include` and `IncludeAll`.
  required final pulumi.Input<String> behavior,

  /// Comma separated list of parameter values.
  final pulumi.Input<String?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behavior': behavior, 'parameters': ?parameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
    );
  }
}
