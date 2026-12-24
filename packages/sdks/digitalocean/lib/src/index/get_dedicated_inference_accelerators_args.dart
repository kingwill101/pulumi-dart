// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_accelerators_filter.dart';
import 'get_dedicated_inference_accelerators_sort.dart';

/// {@template pulumi_index_get_dedicated_inference_accelerators_get_dedicated_inference_accelerators_args_doc}
/// Arguments for getDedicatedInferenceAccelerators.
/// {@endtemplate}
/// {@macro pulumi_index_get_dedicated_inference_accelerators_get_dedicated_inference_accelerators_args_doc}
class const GetDedicatedInferenceAcceleratorsArgs({
  /// The ID of the dedicated inference endpoint to list accelerators for.
  required final pulumi.Input<String> dedicatedInferenceId,

  /// Filter the results. The `filter` block is documented below.
  final pulumi.Input<List<GetDedicatedInferenceAcceleratorsFilter>?>? filters,

  /// Sort the results. The `sort` block is documented below.
  final pulumi.Input<List<GetDedicatedInferenceAcceleratorsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedInferenceId': dedicatedInferenceId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDedicatedInferenceAcceleratorsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceAcceleratorsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDedicatedInferenceAcceleratorsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceAcceleratorsSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedInferenceId: pulumi.decodeInput(
        map['dedicatedInferenceId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceAcceleratorsFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceAcceleratorsSort.fromMap,
        ),
      ),
    );
  }
}
