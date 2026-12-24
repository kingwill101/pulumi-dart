// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_spec_fleetobservability_logging_config_default_config.dart';
import 'get_feature_spec_fleetobservability_logging_config_fleet_scope_logs_config.dart';

class const GetFeatureSpecFleetobservabilityLoggingConfig({
  /// Specified if applying the default routing config to logs not specified in other configs.
  required final pulumi.Input<
    List<GetFeatureSpecFleetobservabilityLoggingConfigDefaultConfig>
  >
  defaultConfigs,

  /// Specified if applying the routing config to all logs for all fleet scopes.
  required final pulumi.Input<
    List<GetFeatureSpecFleetobservabilityLoggingConfigFleetScopeLogsConfig>
  >
  fleetScopeLogsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfigs':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecFleetobservabilityLoggingConfigDefaultConfig>,
            List<Map<String, dynamic>>
          >(
            defaultConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecFleetobservabilityLoggingConfigDefaultConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fleetScopeLogsConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureSpecFleetobservabilityLoggingConfigFleetScopeLogsConfig
            >,
            List<Map<String, dynamic>>
          >(
            fleetScopeLogsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecFleetobservabilityLoggingConfigFleetScopeLogsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfigs: pulumi.decodeInput(
        map['defaultConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecFleetobservabilityLoggingConfigDefaultConfig.fromMap,
        ),
      ),
      fleetScopeLogsConfigs: pulumi.decodeInput(
        map['fleetScopeLogsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecFleetobservabilityLoggingConfigFleetScopeLogsConfig
              .fromMap,
        ),
      ),
    );
  }
}
