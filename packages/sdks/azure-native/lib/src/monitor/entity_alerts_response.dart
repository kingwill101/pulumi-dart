// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_configuration_response.dart';

/// Alert configuration for an entity
class const EntityAlertsResponse({
  /// Alert to be triggered on state change to degraded
  final pulumi.Input<AlertConfigurationResponse?>? degraded,

  /// Alert to be triggered on state change to unhealthy
  final pulumi.Input<AlertConfigurationResponse?>? unhealthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degraded':
          ?pulumi.Input.mapOptionalInputValue<
            AlertConfigurationResponse,
            Map<String, dynamic>
          >(degraded, (value) => value.toMap()),
      'unhealthy':
          ?pulumi.Input.mapOptionalInputValue<
            AlertConfigurationResponse,
            Map<String, dynamic>
          >(unhealthy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degraded: pulumi.decodeOptionalObjectInput(
        map['degraded'],
        AlertConfigurationResponse.fromMap,
      ),
      unhealthy: pulumi.decodeOptionalObjectInput(
        map['unhealthy'],
        AlertConfigurationResponse.fromMap,
      ),
    );
  }
}
