// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_agents_filter.dart';
import 'get_gradientai_agents_sort.dart';

/// {@template pulumi_index_get_gradientai_agents_get_gradientai_agents_args_doc}
/// Arguments for getGradientaiAgents.
/// {@endtemplate}
/// {@macro pulumi_index_get_gradientai_agents_get_gradientai_agents_args_doc}
class const GetGradientaiAgentsArgs({
  final pulumi.Input<List<GetGradientaiAgentsFilter>?>? filters,
  final pulumi.Input<bool?>? onlyDeployed,
  final pulumi.Input<List<GetGradientaiAgentsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onlyDeployed': ?onlyDeployed,
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentsSort,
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
            pulumi.decodeObjectList(value, GetGradientaiAgentsFilter.fromMap),
      ),
      onlyDeployed: pulumi.decodeOptionalInput(
        map['onlyDeployed'],
        pulumi.decodeBool,
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentsSort.fromMap),
      ),
    );
  }
}
