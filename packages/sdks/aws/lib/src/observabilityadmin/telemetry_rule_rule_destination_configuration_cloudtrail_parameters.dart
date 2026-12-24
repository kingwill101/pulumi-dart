// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_rule_destination_configuration_cloudtrail_parameters_advanced_event_selector.dart';

class const TelemetryRuleRuleDestinationConfigurationCloudtrailParameters({
  /// List of advanced event selectors used to filter CloudTrail events. See `advancedEventSelectors` below.
  final pulumi.Input<
    List<
      TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelector
    >?
  >?
  advancedEventSelectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedEventSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelector
            >,
            List<Map<String, dynamic>>
          >(
            advancedEventSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedEventSelectors: pulumi.decodeOptionalInput(
        map['advancedEventSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelector
              .fromMap,
        ),
      ),
    );
  }
}
