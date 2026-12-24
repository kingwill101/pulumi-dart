// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operations_result.dart';

/// Result data returned by getApiShieldOperations.
class const GetApiShieldOperationsInvokeResult({
  /// Direction to order results.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Filter results to only include endpoints containing this pattern.
  final String? endpoint,

  /// Add feature(s) to the results. The feature name that is given here corresponds to the resulting feature object. Have a look at the top-level object description for more details on the specific meaning.
  final List<String>? features,

  /// Filter results to only include the specified hosts.
  final List<String>? hosts,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter results to only include the specified HTTP methods.
  final List<String>? methods,

  /// Field to order by. When requesting a feature, the feature keys are available for ordering as well, e.g., `thresholds.suggested_threshold`.
  /// Available values: "method", "host", "endpoint", "thresholds.$key".
  final String? order,

  /// The items returned by the data source
  final List<GetApiShieldOperationsResult>? results,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'endpoint': ?endpoint,
      'features': ?features,
      'hosts': ?hosts,
      'maxItems': ?maxItems,
      'methods': ?methods,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApiShieldOperationsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      features: pulumi.decodeOptional(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hosts: pulumi.decodeOptional(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      methods: pulumi.decodeOptional(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApiShieldOperationsResult.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
