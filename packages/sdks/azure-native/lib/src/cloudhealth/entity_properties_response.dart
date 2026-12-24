// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_alerts_response.dart';
import 'entity_coordinates_response.dart';
import 'icon_definition_response.dart';
import 'signal_group_response.dart';

/// Properties which are common across all kinds of entities
class EntityPropertiesResponse {
  /// Alert configuration for this entity
  final pulumi.Input<EntityAlertsResponse?>? alerts;

  /// Positioning of the entity on the model canvas
  final pulumi.Input<EntityCoordinatesResponse?>? canvasPosition;

  /// Date when the entity was (soft-)deleted
  final pulumi.Input<String> deletionDate;

  /// Discovered by which discovery rule. If set, the entity cannot be deleted manually.
  final pulumi.Input<String> discoveredBy;

  /// Display name
  final pulumi.Input<String?>? displayName;

  /// Health objective as a percentage of time the entity should be healthy.
  final pulumi.Input<double?>? healthObjective;

  /// Health state of this entity
  final pulumi.Input<String> healthState;

  /// Visual icon definition. If not set, a default icon is used.
  final pulumi.Input<IconDefinitionResponse?>? icon;

  /// Impact of the entity in health state propagation
  final pulumi.Input<String?>? impact;

  /// Entity kind
  final pulumi.Input<String?>? kind;

  /// Optional set of labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? labels;

  /// The status of the last operation.
  final pulumi.Input<String> provisioningState;

  /// Signal groups which are assigned to this entity
  final pulumi.Input<SignalGroupResponse?>? signals;

  /// Creates a new [EntityPropertiesResponse].
  /// [alerts] Alert configuration for this entity
  /// [canvasPosition] Positioning of the entity on the model canvas
  /// [deletionDate] Date when the entity was (soft-)deleted
  /// [discoveredBy] Discovered by which discovery rule. If set, the entity cannot be deleted manually.
  /// [displayName] Display name
  /// [healthObjective] Health objective as a percentage of time the entity should be healthy.
  /// [healthState] Health state of this entity
  /// [icon] Visual icon definition. If not set, a default icon is used.
  /// [impact] Impact of the entity in health state propagation
  /// [kind] Entity kind
  /// [labels] Optional set of labels (key-value pairs)
  /// [provisioningState] The status of the last operation.
  /// [signals] Signal groups which are assigned to this entity
  new({
    this.alerts,
    this.canvasPosition,
    required this.deletionDate,
    required this.discoveredBy,
    this.displayName,
    this.healthObjective,
    required this.healthState,
    this.icon,
    pulumi.Input<String?>? impact,
    pulumi.Input<String?>? kind,
    this.labels,
    required this.provisioningState,
    this.signals,
  }) : impact = impact ?? pulumi.Input.fromValue('Standard'),
       kind = kind ?? pulumi.Input.fromValue('Default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            EntityAlertsResponse,
            Map<String, dynamic>
          >(alerts, (value) => value.toMap()),
      'canvasPosition':
          ?pulumi.Input.mapOptionalInputValue<
            EntityCoordinatesResponse,
            Map<String, dynamic>
          >(canvasPosition, (value) => value.toMap()),
      'deletionDate': deletionDate,
      'discoveredBy': discoveredBy,
      'displayName': ?displayName,
      'healthObjective': ?healthObjective,
      'healthState': healthState,
      'icon':
          ?pulumi.Input.mapOptionalInputValue<
            IconDefinitionResponse,
            Map<String, dynamic>
          >(icon, (value) => value.toMap()),
      'impact': ?impact,
      'kind': ?kind,
      'labels': ?labels,
      'provisioningState': provisioningState,
      'signals':
          ?pulumi.Input.mapOptionalInputValue<
            SignalGroupResponse,
            Map<String, dynamic>
          >(signals, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalObjectInput(
        map['alerts'],
        EntityAlertsResponse.fromMap,
      ),
      canvasPosition: pulumi.decodeOptionalObjectInput(
        map['canvasPosition'],
        EntityCoordinatesResponse.fromMap,
      ),
      deletionDate: pulumi.decodeInput(
        map['deletionDate'],
        pulumi.decodeString,
      ),
      discoveredBy: pulumi.decodeInput(
        map['discoveredBy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      healthObjective: pulumi.decodeOptionalInput(
        map['healthObjective'],
        pulumi.decodeNumber,
      ),
      healthState: pulumi.decodeInput(map['healthState'], pulumi.decodeString),
      icon: pulumi.decodeOptionalObjectInput(
        map['icon'],
        IconDefinitionResponse.fromMap,
      ),
      impact: pulumi.decodeOptionalInput(map['impact'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      signals: pulumi.decodeOptionalObjectInput(
        map['signals'],
        SignalGroupResponse.fromMap,
      ),
    );
  }
}
