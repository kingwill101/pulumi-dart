// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_source_parameters_filter_criteria_filter.dart';

class const PipeSourceParametersFilterCriteria({
  /// Array of up to 5 event patterns. See `filter` Block for details.
  final pulumi.Input<List<PipeSourceParametersFilterCriteriaFilter>?>? filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipeSourceParametersFilterCriteriaFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  PipeSourceParametersFilterCriteriaFilter,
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
          PipeSourceParametersFilterCriteriaFilter.fromMap,
        ),
      ),
    );
  }
}
