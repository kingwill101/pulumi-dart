// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_rule_destination_configuration_waf_logging_parameters_logging_filter.dart';
import 'telemetry_rule_rule_destination_configuration_waf_logging_parameters_redacted_field.dart';

class const TelemetryRuleRuleDestinationConfigurationWafLoggingParameters({
  /// Type of WAF logs to collect (currently `WAF_LOGS`).
  final pulumi.Input<String?>? logType,

  /// Filter configuration that determines which WAF log records to include or exclude. See `loggingFilter` below.
  final pulumi.Input<
    TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilter?
  >?
  loggingFilter,

  /// List of fields to redact from WAF logs. See `redactedFields` below.
  final pulumi.Input<
    List<
      TelemetryRuleRuleDestinationConfigurationWafLoggingParametersRedactedField
    >?
  >?
  redactedFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logType': ?logType,
      'loggingFilter':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilter,
            Map<String, dynamic>
          >(loggingFilter, (value) => value.toMap()),
      'redactedFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TelemetryRuleRuleDestinationConfigurationWafLoggingParametersRedactedField
            >,
            List<Map<String, dynamic>>
          >(
            redactedFields,
            (value) =>
                pulumi.Input.encodeList<
                  TelemetryRuleRuleDestinationConfigurationWafLoggingParametersRedactedField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logType: pulumi.decodeOptionalInput(map['logType'], pulumi.decodeString),
      loggingFilter: pulumi.decodeOptionalObjectInput(
        map['loggingFilter'],
        TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilter
            .fromMap,
      ),
      redactedFields: pulumi.decodeOptionalInput(
        map['redactedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          TelemetryRuleRuleDestinationConfigurationWafLoggingParametersRedactedField
              .fromMap,
        ),
      ),
    );
  }
}
