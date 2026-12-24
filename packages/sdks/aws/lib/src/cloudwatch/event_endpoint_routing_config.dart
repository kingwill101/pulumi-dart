// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_endpoint_routing_config_failover_config.dart';

class const EventEndpointRoutingConfig({
  /// Parameters used for failover. This includes what triggers failover and what happens when it's triggered. Documented below.
  required final pulumi.Input<EventEndpointRoutingConfigFailoverConfig>
  failoverConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverConfig':
          pulumi.Input.mapInputValue<
            EventEndpointRoutingConfigFailoverConfig,
            Map<String, dynamic>
          >(failoverConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverConfig: pulumi.decodeObjectInput(
        map['failoverConfig'],
        EventEndpointRoutingConfigFailoverConfig.fromMap,
      ),
    );
  }
}
