// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exclusion_managed_rule_set_response.dart';

/// Adds exception to allow a request when the condition is satisfied.
class const ExceptionEntryResponse({
  /// The managed rule sets that are associated with the exception.
  final pulumi.Input<List<ExclusionManagedRuleSetResponse>?>?
  exceptionManagedRuleSets,

  /// The variable on which we evaluate the exception condition
  required final pulumi.Input<String> matchVariable,

  /// When the matchVariable points to a key-value pair (e.g, RequestHeader), this identifies the key.
  final pulumi.Input<String?>? selector,

  /// When the matchVariable points to a key-value pair (e.g, RequestHeader), this operates on the selector
  final pulumi.Input<String?>? selectorMatchOperator,

  /// Operates on the allowed values for the matchVariable
  required final pulumi.Input<String> valueMatchOperator,

  /// Allowed values for the matchVariable
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exceptionManagedRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExclusionManagedRuleSetResponse>,
            List<Map<String, dynamic>>
          >(
            exceptionManagedRuleSets,
            (value) =>
                pulumi.Input.encodeList<
                  ExclusionManagedRuleSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchVariable': matchVariable,
      'selector': ?selector,
      'selectorMatchOperator': ?selectorMatchOperator,
      'valueMatchOperator': valueMatchOperator,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exceptionManagedRuleSets: pulumi.decodeOptionalInput(
        map['exceptionManagedRuleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          ExclusionManagedRuleSetResponse.fromMap,
        ),
      ),
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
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
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
