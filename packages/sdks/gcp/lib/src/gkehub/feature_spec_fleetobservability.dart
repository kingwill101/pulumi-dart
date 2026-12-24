// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_spec_fleetobservability_logging_config.dart';

class const FeatureSpecFleetobservability({
  /// Specified if fleet logging feature is enabled for the entire fleet. If UNSPECIFIED, fleet logging feature is disabled for the entire fleet.
  /// Structure is documented below.
  final pulumi.Input<FeatureSpecFleetobservabilityLoggingConfig?>?
  loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpecFleetobservabilityLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        FeatureSpecFleetobservabilityLoggingConfig.fromMap,
      ),
    );
  }
}
