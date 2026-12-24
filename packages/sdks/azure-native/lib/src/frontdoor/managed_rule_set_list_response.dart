// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_set_exception_list_response.dart';
import 'managed_rule_set_response.dart';

/// Defines the list of managed rule sets for the policy.
class const ManagedRuleSetListResponse({
  /// List of exceptions applied on the managed rule sets.
  final pulumi.Input<ManagedRuleSetExceptionListResponse?>? exceptionsList,

  /// List of rule sets.
  final pulumi.Input<List<ManagedRuleSetResponse>?>? managedRuleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exceptionsList':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedRuleSetExceptionListResponse,
            Map<String, dynamic>
          >(exceptionsList, (value) => value.toMap()),
      'managedRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleSetResponse>,
            List<Map<String, dynamic>>
          >(
            managedRuleSets,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exceptionsList: pulumi.decodeOptionalObjectInput(
        map['exceptionsList'],
        ManagedRuleSetExceptionListResponse.fromMap,
      ),
      managedRuleSets: pulumi.decodeOptionalInput(
        map['managedRuleSets'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedRuleSetResponse.fromMap),
      ),
    );
  }
}
