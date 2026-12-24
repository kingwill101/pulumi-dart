// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_response.dart';

class const CompositeFilterResponse({
  /// The logic operator of the sub filter.
  required final pulumi.Input<String> logicOperator,

  /// Sub filters.
  required final pulumi.Input<List<FilterResponse>> subFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logicOperator': logicOperator,
      'subFilters':
          pulumi.Input.mapInputValue<
            List<FilterResponse>,
            List<Map<String, dynamic>>
          >(
            subFilters,
            (value) =>
                pulumi.Input.encodeList<FilterResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logicOperator: pulumi.decodeInput(
        map['logicOperator'],
        pulumi.decodeString,
      ),
      subFilters: pulumi.decodeInput(
        map['subFilters'],
        (value) => pulumi.decodeObjectList(value, FilterResponse.fromMap),
      ),
    );
  }
}
