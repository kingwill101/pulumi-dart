// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_rule_destination_configuration_cloudtrail_parameters_advanced_event_selector_field_selector.dart';

class const TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelector({
  /// List of field selectors that compose the selector statement. See `fieldSelectors` below.
  final pulumi.Input<
    List<
      TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelectorFieldSelector
    >?
  >?
  fieldSelectors,

  /// Descriptive name for the advanced event selector.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelectorFieldSelector
            >,
            List<Map<String, dynamic>>
          >(
            fieldSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelectorFieldSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldSelectors: pulumi.decodeOptionalInput(
        map['fieldSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          TelemetryRuleRuleDestinationConfigurationCloudtrailParametersAdvancedEventSelectorFieldSelector
              .fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
