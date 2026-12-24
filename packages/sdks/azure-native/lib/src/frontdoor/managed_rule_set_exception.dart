// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_set_scope.dart';

/// Excludes whole requests from managed rule evaluation according to match conditions.
class const ManagedRuleSetException({
  /// List of values to be matched with.
  required final pulumi.Input<List<String>> matchValues,

  /// The variable to be evaluated for excluding the request.
  required final pulumi.Input<dynamic> matchVariable,

  /// Scope(s) of the exception.
  required final pulumi.Input<List<ManagedRuleSetScope>> scopes,

  /// When matchVariable is a collection, operator used to specify which elements
  /// in the collection this exception applies to.
  /// Currently supported only for RequestHeaderNames.
  final pulumi.Input<String?>? selector,

  /// Comparison operator to apply to the selector when specifying which elements
  /// in the collection this exception applies to.
  final pulumi.Input<dynamic>? selectorMatchOperator,

  /// Comparison operator to apply to the value to be matched.
  required final pulumi.Input<dynamic> valueMatchOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': matchValues,
      'matchVariable': matchVariable,
      'scopes':
          pulumi.Input.mapInputValue<
            List<ManagedRuleSetScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleSetScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selector': ?selector,
      'selectorMatchOperator': ?selectorMatchOperator,
      'valueMatchOperator': valueMatchOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchValues: pulumi.decodeInput(
        map['matchValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchVariable: pulumi.decodeInput(map['matchVariable'], (value) => value),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(value, ManagedRuleSetScope.fromMap),
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      selectorMatchOperator: pulumi.decodeOptionalInput(
        map['selectorMatchOperator'],
        (value) => value,
      ),
      valueMatchOperator: pulumi.decodeInput(
        map['valueMatchOperator'],
        (value) => value,
      ),
    );
  }
}
