// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inferences_filter.dart';
import 'get_dedicated_inferences_sort.dart';

/// {@template pulumi_index_get_dedicated_inferences_get_dedicated_inferences_args_doc}
/// Arguments for getDedicatedInferences.
/// {@endtemplate}
/// {@macro pulumi_index_get_dedicated_inferences_get_dedicated_inferences_args_doc}
class const GetDedicatedInferencesArgs({
  /// Filter the results. The `filter` block is documented below.
  final pulumi.Input<List<GetDedicatedInferencesFilter>?>? filters,

  /// Sort the results. The `sort` block is documented below.
  final pulumi.Input<List<GetDedicatedInferencesSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDedicatedInferencesFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferencesFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDedicatedInferencesSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferencesSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferencesFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetDedicatedInferencesSort.fromMap),
      ),
    );
  }
}
