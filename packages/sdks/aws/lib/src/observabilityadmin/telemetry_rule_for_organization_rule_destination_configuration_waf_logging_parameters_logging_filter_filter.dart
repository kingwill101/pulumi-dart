// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_for_organization_rule_destination_configuration_waf_logging_parameters_logging_filter_filter_condition.dart';

class const TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilter({
  /// Action to take for matching log records. Valid values: `KEEP`, `DROP`.
  final pulumi.Input<String?>? behavior,

  /// Conditions that determine if a log record matches this filter. See `conditions` below.
  final pulumi.Input<
    List<
      TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterCondition
    >?
  >?
  conditions,

  /// Whether the log record must meet all conditions or any condition. Valid values: `MEETS_ALL`, `MEETS_ANY`.
  final pulumi.Input<String?>? requirement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': ?behavior,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterCondition
            >,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requirement': ?requirement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeOptionalInput(
        map['behavior'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          TelemetryRuleForOrganizationRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilterCondition
              .fromMap,
        ),
      ),
      requirement: pulumi.decodeOptionalInput(
        map['requirement'],
        pulumi.decodeString,
      ),
    );
  }
}
