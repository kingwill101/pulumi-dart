// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_api_shield_operations_get_api_shield_operations_args_doc}
/// Arguments for getApiShieldOperations.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_shield_operations_get_api_shield_operations_args_doc}
class const GetApiShieldOperationsArgs({
  /// Direction to order results.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter results to only include endpoints containing this pattern.
  final pulumi.Input<String?>? endpoint,

  /// Add feature(s) to the results. The feature name that is given here corresponds to the resulting feature object. Have a look at the top-level object description for more details on the specific meaning.
  final pulumi.Input<List<String>?>? features,

  /// Filter results to only include the specified hosts.
  final pulumi.Input<List<String>?>? hosts,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter results to only include the specified HTTP methods.
  final pulumi.Input<List<String>?>? methods,

  /// Field to order by. When requesting a feature, the feature keys are available for ordering as well, e.g., `thresholds.suggested_threshold`.
  /// Available values: "method", "host", "endpoint", "thresholds.$key".
  final pulumi.Input<String?>? order,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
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
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
