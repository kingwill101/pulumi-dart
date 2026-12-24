// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditions.dart';
import 'scope.dart';

/// Action rule with action group configuration
class const ActionGroup({
  /// Action group to trigger if action rule matches
  required final pulumi.Input<String> actionGroupId,

  /// conditions on which alerts will be filtered
  final pulumi.Input<Conditions?>? conditions,

  /// Description of action rule
  final pulumi.Input<String?>? description,

  /// scope on which action rule will apply
  final pulumi.Input<Scope?>? scope,

  /// Indicates if the given action rule is enabled or disabled
  final pulumi.Input<dynamic>? status,

  /// Indicates type of action rule
  /// Expected value is 'ActionGroup'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupId': actionGroupId,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<Conditions, Map<String, dynamic>>(
            conditions,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'scope': ?pulumi.Input.mapOptionalInputValue<Scope, Map<String, dynamic>>(
        scope,
        (value) => value.toMap(),
      ),
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupId: pulumi.decodeInput(
        map['actionGroupId'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        Conditions.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(map['scope'], Scope.fromMap),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
