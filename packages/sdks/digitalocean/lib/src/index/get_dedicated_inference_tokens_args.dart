// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_tokens_filter.dart';
import 'get_dedicated_inference_tokens_sort.dart';

/// {@template pulumi_index_get_dedicated_inference_tokens_get_dedicated_inference_tokens_args_doc}
/// Arguments for getDedicatedInferenceTokens.
/// {@endtemplate}
/// {@macro pulumi_index_get_dedicated_inference_tokens_get_dedicated_inference_tokens_args_doc}
class const GetDedicatedInferenceTokensArgs({
  /// The ID of the dedicated inference endpoint to list tokens for.
  required final pulumi.Input<String> dedicatedInferenceId,

  /// Filter the results. The `filter` block is documented below.
  final pulumi.Input<List<GetDedicatedInferenceTokensFilter>?>? filters,

  /// Sort the results. The `sort` block is documented below.
  final pulumi.Input<List<GetDedicatedInferenceTokensSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedInferenceId': dedicatedInferenceId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDedicatedInferenceTokensFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceTokensFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDedicatedInferenceTokensSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceTokensSort,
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
          GetDedicatedInferenceTokensFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceTokensSort.fromMap,
        ),
      ),
    );
  }
}
