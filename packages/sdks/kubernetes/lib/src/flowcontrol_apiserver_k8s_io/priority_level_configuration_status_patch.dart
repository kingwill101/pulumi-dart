// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'priority_level_configuration_condition_patch.dart';

/// PriorityLevelConfigurationStatus represents the current state of a "request-priority".
class const PriorityLevelConfigurationStatusPatch({
  /// `conditions` is the current state of "request-priority".
  final pulumi.Input<List<PriorityLevelConfigurationConditionPatch>?>?
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PriorityLevelConfigurationConditionPatch>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  PriorityLevelConfigurationConditionPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          PriorityLevelConfigurationConditionPatch.fromMap,
        ),
      ),
    );
  }
}
