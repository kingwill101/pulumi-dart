// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_set_response.dart';

/// Defines the list of managed rule sets for the policy.
class const ManagedRuleSetListResponse({
  /// List of rule sets.
  final pulumi.Input<List<ManagedRuleSetResponse>?>? managedRuleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      managedRuleSets: pulumi.decodeOptionalInput(
        map['managedRuleSets'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedRuleSetResponse.fromMap),
      ),
    );
  }
}
