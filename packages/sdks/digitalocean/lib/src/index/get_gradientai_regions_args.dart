// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_regions_filter.dart';
import 'get_gradientai_regions_sort.dart';

/// {@template pulumi_index_get_gradientai_regions_get_gradientai_regions_args_doc}
/// Arguments for getGradientaiRegions.
/// {@endtemplate}
/// {@macro pulumi_index_get_gradientai_regions_get_gradientai_regions_args_doc}
class const GetGradientaiRegionsArgs({
  final pulumi.Input<List<GetGradientaiRegionsFilter>?>? filters,
  final pulumi.Input<List<GetGradientaiRegionsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiRegionsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiRegionsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiRegionsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiRegionsSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiRegionsFilter.fromMap),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiRegionsSort.fromMap),
      ),
    );
  }
}
