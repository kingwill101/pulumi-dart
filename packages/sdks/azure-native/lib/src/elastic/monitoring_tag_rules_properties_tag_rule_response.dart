// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_rules_response.dart';

/// Definition of the properties for a TagRules resource.
class const MonitoringTagRulesPropertiesTagRuleResponse({
  /// Rules for sending logs.
  final pulumi.Input<LogRulesResponse?>? logRules,

  /// Provisioning state of the monitoring tag rules.
  final pulumi.Input<String?>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logRules':
          ?pulumi.Input.mapOptionalInputValue<
            LogRulesResponse,
            Map<String, dynamic>
          >(logRules, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logRules: pulumi.decodeOptionalObjectInput(
        map['logRules'],
        LogRulesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
