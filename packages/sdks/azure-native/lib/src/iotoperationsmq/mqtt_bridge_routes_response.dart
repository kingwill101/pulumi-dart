// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mqtt_bridge_route_shared_subscription_response.dart';

/// MqttBridgeTopicMap route properties
class MqttBridgeRoutesResponse {
  /// Direction of the route.
  final pulumi.Input<String> direction;

  /// Name of the route.
  final pulumi.Input<String> name;

  /// Qos for MQTT connection.
  final pulumi.Input<int?>? qos;

  /// Shared subscription topic details.
  final pulumi.Input<MqttBridgeRouteSharedSubscriptionResponse?>?
  sharedSubscription;

  /// Source topic of the route.
  final pulumi.Input<String> source;

  /// Target topic of the route. Ignore if same as source
  final pulumi.Input<String?>? target;

  /// Creates a new [MqttBridgeRoutesResponse].
  /// [direction] Direction of the route.
  /// [name] Name of the route.
  /// [qos] Qos for MQTT connection.
  /// [sharedSubscription] Shared subscription topic details.
  /// [source] Source topic of the route.
  /// [target] Target topic of the route. Ignore if same as source
  new({
    required this.direction,
    required this.name,
    pulumi.Input<int?>? qos,
    this.sharedSubscription,
    required this.source,
    this.target,
  }) : qos = qos ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'name': name,
      'qos': ?qos,
      'sharedSubscription':
          ?pulumi.Input.mapOptionalInputValue<
            MqttBridgeRouteSharedSubscriptionResponse,
            Map<String, dynamic>
          >(sharedSubscription, (value) => value.toMap()),
      'source': source,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      qos: pulumi.decodeOptionalInput(map['qos'], pulumi.decodeInt),
      sharedSubscription: pulumi.decodeOptionalObjectInput(
        map['sharedSubscription'],
        MqttBridgeRouteSharedSubscriptionResponse.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
