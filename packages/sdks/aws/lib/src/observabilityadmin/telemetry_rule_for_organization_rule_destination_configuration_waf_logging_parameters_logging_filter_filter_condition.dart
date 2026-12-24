// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_for_organization_rule_destination_configuration_waf_logging_parameters_logging_filter_filter_condition_action_condition.dart';
import 'telemetry_rule_for_organization_rule_destination_configuration_waf_logging_parameters_logging_filter_filter_condition_label_name_condition.dart';

class const TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterCondition({
  /// Condition that matches based on the WAF action. See `actionCondition` below.
  final pulumi.Input<
    TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionActionCondition?
  >?
  actionCondition,

  /// Condition that matches based on WAF rule labels. See `labelNameCondition` below.
  final pulumi.Input<
    TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionLabelNameCondition?
  >?
  labelNameCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionCondition':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionActionCondition,
            Map<String, dynamic>
          >(actionCondition, (value) => value.toMap()),
      'labelNameCondition':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionLabelNameCondition,
            Map<String, dynamic>
          >(labelNameCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionCondition: pulumi.decodeOptionalObjectInput(
        map['actionCondition'],
        TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionActionCondition
            .fromMap,
      ),
      labelNameCondition: pulumi.decodeOptionalObjectInput(
        map['labelNameCondition'],
        TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterConditionLabelNameCondition
            .fromMap,
      ),
    );
  }
}
