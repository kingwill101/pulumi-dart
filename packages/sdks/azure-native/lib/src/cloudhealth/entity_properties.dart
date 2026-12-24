// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_alerts.dart';
import 'entity_coordinates.dart';
import 'icon_definition.dart';
import 'signal_group.dart';

/// Properties which are common across all kinds of entities
class EntityProperties {
  /// Alert configuration for this entity
  final pulumi.Input<EntityAlerts?>? alerts;

  /// Positioning of the entity on the model canvas
  final pulumi.Input<EntityCoordinates?>? canvasPosition;

  /// Display name
  final pulumi.Input<String?>? displayName;

  /// Health objective as a percentage of time the entity should be healthy.
  final pulumi.Input<double?>? healthObjective;

  /// Visual icon definition. If not set, a default icon is used.
  final pulumi.Input<IconDefinition?>? icon;

  /// Impact of the entity in health state propagation
  final pulumi.Input<dynamic>? impact;

  /// Entity kind
  final pulumi.Input<String?>? kind;

  /// Optional set of labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? labels;

  /// Signal groups which are assigned to this entity
  final pulumi.Input<SignalGroup?>? signals;

  /// Creates a new [EntityProperties].
  /// [alerts] Alert configuration for this entity
  /// [canvasPosition] Positioning of the entity on the model canvas
  /// [displayName] Display name
  /// [healthObjective] Health objective as a percentage of time the entity should be healthy.
  /// [icon] Visual icon definition. If not set, a default icon is used.
  /// [impact] Impact of the entity in health state propagation
  /// [kind] Entity kind
  /// [labels] Optional set of labels (key-value pairs)
  /// [signals] Signal groups which are assigned to this entity
  new({
    this.alerts,
    this.canvasPosition,
    this.displayName,
    this.healthObjective,
    this.icon,
    pulumi.Input<dynamic>? impact,
    pulumi.Input<String?>? kind,
    this.labels,
    this.signals,
  }) : impact = impact ?? pulumi.Input.fromValue('Standard'),
       kind = kind ?? pulumi.Input.fromValue('Default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            EntityAlerts,
            Map<String, dynamic>
          >(alerts, (value) => value.toMap()),
      'canvasPosition':
          ?pulumi.Input.mapOptionalInputValue<
            EntityCoordinates,
            Map<String, dynamic>
          >(canvasPosition, (value) => value.toMap()),
      'displayName': ?displayName,
      'healthObjective': ?healthObjective,
      'icon':
          ?pulumi.Input.mapOptionalInputValue<
            IconDefinition,
            Map<String, dynamic>
          >(icon, (value) => value.toMap()),
      'impact': ?impact,
      'kind': ?kind,
      'labels': ?labels,
      'signals':
          ?pulumi.Input.mapOptionalInputValue<
            SignalGroup,
            Map<String, dynamic>
          >(signals, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalObjectInput(
        map['alerts'],
        EntityAlerts.fromMap,
      ),
      canvasPosition: pulumi.decodeOptionalObjectInput(
        map['canvasPosition'],
        EntityCoordinates.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      healthObjective: pulumi.decodeOptionalInput(
        map['healthObjective'],
        pulumi.decodeNumber,
      ),
      icon: pulumi.decodeOptionalObjectInput(
        map['icon'],
        IconDefinition.fromMap,
      ),
      impact: pulumi.decodeOptionalInput(map['impact'], (value) => value),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      signals: pulumi.decodeOptionalObjectInput(
        map['signals'],
        SignalGroup.fromMap,
      ),
    );
  }
}
