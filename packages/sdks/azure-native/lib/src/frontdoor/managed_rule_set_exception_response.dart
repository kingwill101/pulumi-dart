// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_set_scope_response.dart';

/// Excludes whole requests from managed rule evaluation according to match conditions.
class const ManagedRuleSetExceptionResponse({
  /// List of values to be matched with.
  required final pulumi.Input<List<String>> matchValues,

  /// The variable to be evaluated for excluding the request.
  required final pulumi.Input<String> matchVariable,

  /// Scope(s) of the exception.
  required final pulumi.Input<List<ManagedRuleSetScopeResponse>> scopes,

  /// When matchVariable is a collection, operator used to specify which elements
  /// in the collection this exception applies to.
  /// Currently supported only for RequestHeaderNames.
  final pulumi.Input<String?>? selector,

  /// Comparison operator to apply to the selector when specifying which elements
  /// in the collection this exception applies to.
  final pulumi.Input<String?>? selectorMatchOperator,

  /// Comparison operator to apply to the value to be matched.
  required final pulumi.Input<String> valueMatchOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': matchValues,
      'matchVariable': matchVariable,
      'scopes':
          pulumi.Input.mapInputValue<
            List<ManagedRuleSetScopeResponse>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleSetScopeResponse,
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
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedRuleSetScopeResponse.fromMap),
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      selectorMatchOperator: pulumi.decodeOptionalInput(
        map['selectorMatchOperator'],
        pulumi.decodeString,
      ),
      valueMatchOperator: pulumi.decodeInput(
        map['valueMatchOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
