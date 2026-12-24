// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_models_filter.dart';
import 'get_gradientai_models_sort.dart';

/// {@template pulumi_index_get_gradientai_models_get_gradientai_models_args_doc}
/// Arguments for getGradientaiModels.
/// {@endtemplate}
/// {@macro pulumi_index_get_gradientai_models_get_gradientai_models_args_doc}
class const GetGradientaiModelsArgs({
  final pulumi.Input<List<GetGradientaiModelsFilter>?>? filters,
  final pulumi.Input<List<GetGradientaiModelsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiModelsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiModelsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiModelsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiModelsSort,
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
            pulumi.decodeObjectList(value, GetGradientaiModelsFilter.fromMap),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiModelsSort.fromMap),
      ),
    );
  }
}
