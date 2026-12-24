// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_set_exception.dart';

/// Defines the list of exceptions for the managed rule sets.
class const ManagedRuleSetExceptionList({
  /// List of exceptions.
  final pulumi.Input<List<ManagedRuleSetException>?>? exceptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exceptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleSetException>,
            List<Map<String, dynamic>>
          >(
            exceptions,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleSetException,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exceptions: pulumi.decodeOptionalInput(
        map['exceptions'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedRuleSetException.fromMap),
      ),
    );
  }
}
