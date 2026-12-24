// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_openai_api_keys_filter.dart';
import 'get_gradientai_openai_api_keys_sort.dart';

/// {@template pulumi_index_get_gradientai_openai_api_keys_get_gradientai_openai_api_keys_args_doc}
/// Arguments for getGradientaiOpenaiApiKeys.
/// {@endtemplate}
/// {@macro pulumi_index_get_gradientai_openai_api_keys_get_gradientai_openai_api_keys_args_doc}
class const GetGradientaiOpenaiApiKeysArgs({
  final pulumi.Input<List<GetGradientaiOpenaiApiKeysFilter>?>? filters,
  final pulumi.Input<List<GetGradientaiOpenaiApiKeysSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiOpenaiApiKeysFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiOpenaiApiKeysFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiOpenaiApiKeysSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiOpenaiApiKeysSort,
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
          GetGradientaiOpenaiApiKeysFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiOpenaiApiKeysSort.fromMap,
        ),
      ),
    );
  }
}
