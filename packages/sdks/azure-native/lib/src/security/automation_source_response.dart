// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_set_response.dart';

/// The source event types which evaluate the security automation set of rules. For example - security alerts and security assessments. To learn more about the supported security events data models schemas - please visit https://aka.ms/ASCAutomationSchemas.
class const AutomationSourceResponse({
  /// A valid event source type.
  final pulumi.Input<String?>? eventSource,

  /// A set of rules which evaluate upon event interception. A logical disjunction is applied between defined rule sets (logical 'or').
  final pulumi.Input<List<AutomationRuleSetResponse>?>? ruleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventSource': ?eventSource,
      'ruleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationRuleSetResponse>,
            List<Map<String, dynamic>>
          >(
            ruleSets,
            (value) =>
                pulumi.Input.encodeList<
                  AutomationRuleSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventSource: pulumi.decodeOptionalInput(
        map['eventSource'],
        pulumi.decodeString,
      ),
      ruleSets: pulumi.decodeOptionalInput(
        map['ruleSets'],
        (value) =>
            pulumi.decodeObjectList(value, AutomationRuleSetResponse.fromMap),
      ),
    );
  }
}
