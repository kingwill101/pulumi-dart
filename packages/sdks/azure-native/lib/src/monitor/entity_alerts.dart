// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_configuration.dart';

/// Alert configuration for an entity
class const EntityAlerts({
  /// Alert to be triggered on state change to degraded
  final pulumi.Input<AlertConfiguration?>? degraded,

  /// Alert to be triggered on state change to unhealthy
  final pulumi.Input<AlertConfiguration?>? unhealthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'degraded':
          ?pulumi.Input.mapOptionalInputValue<
            AlertConfiguration,
            Map<String, dynamic>
          >(degraded, (value) => value.toMap()),
      'unhealthy':
          ?pulumi.Input.mapOptionalInputValue<
            AlertConfiguration,
            Map<String, dynamic>
          >(unhealthy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      degraded: pulumi.decodeOptionalObjectInput(
        map['degraded'],
        AlertConfiguration.fromMap,
      ),
      unhealthy: pulumi.decodeOptionalObjectInput(
        map['unhealthy'],
        AlertConfiguration.fromMap,
      ),
    );
  }
}
