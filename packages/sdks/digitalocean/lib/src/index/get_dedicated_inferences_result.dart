// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inferences_dedicated_inference.dart';
import 'get_dedicated_inferences_filter.dart';
import 'get_dedicated_inferences_sort.dart';

/// Result data returned by getDedicatedInferences.
class const GetDedicatedInferencesResult({
  /// A list of dedicated inference endpoints satisfying any `filter` and `sort` criteria. Each element contains the following attributes:
  final List<GetDedicatedInferencesDedicatedInference>? dedicatedInferences,
  final List<GetDedicatedInferencesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetDedicatedInferencesSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedInferences': ?switch (dedicatedInferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferencesDedicatedInference,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferencesFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferencesSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedInferences: pulumi.decodeOptional(
        map['dedicatedInferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferencesDedicatedInference.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferencesFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetDedicatedInferencesSort.fromMap),
      ),
    );
  }
}
