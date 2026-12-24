// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_endpoint_routing_config_failover_config_primary.dart';
import 'event_endpoint_routing_config_failover_config_secondary.dart';

class const EventEndpointRoutingConfigFailoverConfig({
  /// Parameters used for the primary Region. Documented below.
  required final pulumi.Input<EventEndpointRoutingConfigFailoverConfigPrimary>
  primary,

  /// Parameters used for the secondary Region, the Region that events are routed to when failover is triggered or event replication is enabled. Documented below.
  required final pulumi.Input<EventEndpointRoutingConfigFailoverConfigSecondary>
  secondary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primary':
          pulumi.Input.mapInputValue<
            EventEndpointRoutingConfigFailoverConfigPrimary,
            Map<String, dynamic>
          >(primary, (value) => value.toMap()),
      'secondary':
          pulumi.Input.mapInputValue<
            EventEndpointRoutingConfigFailoverConfigSecondary,
            Map<String, dynamic>
          >(secondary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primary: pulumi.decodeObjectInput(
        map['primary'],
        EventEndpointRoutingConfigFailoverConfigPrimary.fromMap,
      ),
      secondary: pulumi.decodeObjectInput(
        map['secondary'],
        EventEndpointRoutingConfigFailoverConfigSecondary.fromMap,
      ),
    );
  }
}
