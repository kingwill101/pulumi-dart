// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_response.dart';

/// Definition of Filter
class const FilterWafv2LoggingConfigurationResponse({
  /// How to handle logs that satisfy the filter's conditions and requirement.
  final pulumi.Input<String?>? behavior,

  /// Match conditions for the filter.
  final pulumi.Input<List<ConditionResponse>?>? conditions,

  /// Logic to apply to the filtering conditions. You can specify that, in order to satisfy the filter, a log must match all conditions or must match at least one condition.
  final pulumi.Input<String?>? requirement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': ?behavior,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requirement': ?requirement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeOptionalInput(
        map['behavior'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, ConditionResponse.fromMap),
      ),
      requirement: pulumi.decodeOptionalInput(
        map['requirement'],
        pulumi.decodeString,
      ),
    );
  }
}
