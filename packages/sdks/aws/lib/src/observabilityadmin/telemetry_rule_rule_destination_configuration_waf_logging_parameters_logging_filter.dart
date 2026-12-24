// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_rule_destination_configuration_waf_logging_parameters_logging_filter_filter.dart';

class const TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilter({
  /// Default action for log records that do not match any filter. Valid values: `KEEP`, `DROP`.
  final pulumi.Input<String?>? defaultBehavior,

  /// List of filter configurations. See `filters` below.
  final pulumi.Input<
    List<
      TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilter
    >?
  >?
  filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBehavior': ?defaultBehavior,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilter
            >,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBehavior: pulumi.decodeOptionalInput(
        map['defaultBehavior'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          TelemetryRuleRuleDestinationConfigurationWafLoggingParametersLoggingFilterFilter
              .fromMap,
        ),
      ),
    );
  }
}
