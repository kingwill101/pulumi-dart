// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_predicate_condition.dart';

class const TriggerPredicate({
  /// List of the conditions that determine when the trigger will fire. See `conditions`.
  required final pulumi.Input<List<TriggerPredicateCondition>> conditions,

  /// How to handle multiple conditions. Defaults to `AND`. Valid values are `AND` or `ANY`.
  final pulumi.Input<String?>? logical,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<TriggerPredicateCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerPredicateCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logical': ?logical,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, TriggerPredicateCondition.fromMap),
      ),
      logical: pulumi.decodeOptionalInput(map['logical'], pulumi.decodeString),
    );
  }
}
