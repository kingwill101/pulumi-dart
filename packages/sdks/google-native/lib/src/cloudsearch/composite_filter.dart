// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'composite_filter_logic_operator.dart';
import 'filter.dart';

class const CompositeFilter({
  /// The logic operator of the sub filter.
  final pulumi.Input<CompositeFilterLogicOperator?>? logicOperator,

  /// Sub filters.
  final pulumi.Input<List<Filter>?>? subFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logicOperator':
          ?pulumi.Input.mapOptionalInputValue<
            CompositeFilterLogicOperator,
            String
          >(logicOperator, (value) => value.wireValue),
      'subFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<Filter>,
            List<Map<String, dynamic>>
          >(
            subFilters,
            (value) => pulumi.Input.encodeList<Filter, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logicOperator: pulumi.decodeEnumOptionalInput(
        map['logicOperator'],
        CompositeFilterLogicOperator.fromValue,
      ),
      subFilters: pulumi.decodeOptionalInput(
        map['subFilters'],
        (value) => pulumi.decodeObjectList(value, Filter.fromMap),
      ),
    );
  }
}
