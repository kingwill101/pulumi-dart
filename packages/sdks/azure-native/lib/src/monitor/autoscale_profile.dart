// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recurrence.dart';
import 'scale_capacity.dart';
import 'scale_rule.dart';
import 'time_window.dart';

/// Autoscale profile.
class const AutoscaleProfile({
  /// the number of instances that can be used during this profile.
  required final pulumi.Input<ScaleCapacity> capacity,

  /// the specific date-time for the profile. This element is not used if the Recurrence element is used.
  final pulumi.Input<TimeWindow?>? fixedDate,

  /// the name of the profile.
  required final pulumi.Input<String> name,

  /// the repeating times at which this profile begins. This element is not used if the FixedDate element is used.
  final pulumi.Input<Recurrence?>? recurrence,

  /// the collection of rules that provide the triggers and parameters for the scaling action. A maximum of 10 rules can be specified.
  required final pulumi.Input<List<ScaleRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          pulumi.Input.mapInputValue<ScaleCapacity, Map<String, dynamic>>(
            capacity,
            (value) => value.toMap(),
          ),
      'fixedDate':
          ?pulumi.Input.mapOptionalInputValue<TimeWindow, Map<String, dynamic>>(
            fixedDate,
            (value) => value.toMap(),
          ),
      'name': name,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<Recurrence, Map<String, dynamic>>(
            recurrence,
            (value) => value.toMap(),
          ),
      'rules':
          pulumi
              .Input.mapInputValue<List<ScaleRule>, List<Map<String, dynamic>>>(
            rules,
            (value) => pulumi.Input.encodeList<ScaleRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeObjectInput(
        map['capacity'],
        ScaleCapacity.fromMap,
      ),
      fixedDate: pulumi.decodeOptionalObjectInput(
        map['fixedDate'],
        TimeWindow.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        Recurrence.fromMap,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, ScaleRule.fromMap),
      ),
    );
  }
}
