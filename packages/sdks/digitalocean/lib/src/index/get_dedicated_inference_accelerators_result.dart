// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_accelerators_accelerator.dart';
import 'get_dedicated_inference_accelerators_filter.dart';
import 'get_dedicated_inference_accelerators_sort.dart';

/// Result data returned by getDedicatedInferenceAccelerators.
class const GetDedicatedInferenceAcceleratorsResult({
  /// A list of accelerators satisfying any `filter` and `sort` criteria. Each element contains:
  final List<GetDedicatedInferenceAcceleratorsAccelerator>? accelerators,
  final String? dedicatedInferenceId,
  final List<GetDedicatedInferenceAcceleratorsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetDedicatedInferenceAcceleratorsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerators': ?switch (accelerators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceAcceleratorsAccelerator,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dedicatedInferenceId': ?dedicatedInferenceId,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceAcceleratorsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceAcceleratorsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerators: pulumi.decodeOptional(
        map['accelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceAcceleratorsAccelerator.fromMap,
        ),
      ),
      dedicatedInferenceId: pulumi.decodeOptional(
        map['dedicatedInferenceId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceAcceleratorsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceAcceleratorsSort.fromMap,
        ),
      ),
    );
  }
}
