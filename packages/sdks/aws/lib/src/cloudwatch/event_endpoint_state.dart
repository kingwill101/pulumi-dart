// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_endpoint_event_bus.dart';
import 'event_endpoint_replication_config.dart';
import 'event_endpoint_routing_config.dart';

/// Input properties used for looking up and filtering EventEndpoint resources.
class const EventEndpointState({
  /// The ARN of the endpoint that was created.
  final pulumi.Input<String?>? arn,

  /// A description of the global endpoint.
  final pulumi.Input<String?>? description,

  /// The URL of the endpoint that was created.
  final pulumi.Input<String?>? endpointUrl,

  /// The event buses to use. The names of the event buses must be identical in each Region. Exactly two event buses are required. Documented below.
  final pulumi.Input<List<EventEndpointEventBus>?>? eventBuses,

  /// The name of the global endpoint.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Parameters used for replication. Documented below.
  final pulumi.Input<EventEndpointReplicationConfig?>? replicationConfig,

  /// The ARN of the IAM role used for replication between event buses.
  final pulumi.Input<String?>? roleArn,

  /// Parameters used for routing, including the health check and secondary Region. Documented below.
  final pulumi.Input<EventEndpointRoutingConfig?>? routingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'endpointUrl': ?endpointUrl,
      'eventBuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventEndpointEventBus>,
            List<Map<String, dynamic>>
          >(
            eventBuses,
            (value) =>
                pulumi.Input.encodeList<
                  EventEndpointEventBus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'replicationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventEndpointReplicationConfig,
            Map<String, dynamic>
          >(replicationConfig, (value) => value.toMap()),
      'roleArn': ?roleArn,
      'routingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventEndpointRoutingConfig,
            Map<String, dynamic>
          >(routingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointUrl: pulumi.decodeOptionalInput(
        map['endpointUrl'],
        pulumi.decodeString,
      ),
      eventBuses: pulumi.decodeOptionalInput(
        map['eventBuses'],
        (value) =>
            pulumi.decodeObjectList(value, EventEndpointEventBus.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationConfig: pulumi.decodeOptionalObjectInput(
        map['replicationConfig'],
        EventEndpointReplicationConfig.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      routingConfig: pulumi.decodeOptionalObjectInput(
        map['routingConfig'],
        EventEndpointRoutingConfig.fromMap,
      ),
    );
  }
}
