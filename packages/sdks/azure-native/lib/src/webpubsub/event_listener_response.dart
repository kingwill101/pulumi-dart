// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_hub_endpoint_response.dart';
import 'event_name_filter_response.dart';

/// A setting defines which kinds of events should be sent to which endpoint.
class const EventListenerResponse({
  /// An endpoint specifying where Web PubSub should send events to.
  required final pulumi.Input<EventHubEndpointResponse> endpoint,

  /// A base class for event filter which determines whether an event should be sent to an event listener.
  required final pulumi.Input<EventNameFilterResponse> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint':
          pulumi.Input.mapInputValue<
            EventHubEndpointResponse,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'filter':
          pulumi.Input.mapInputValue<
            EventNameFilterResponse,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeObjectInput(
        map['endpoint'],
        EventHubEndpointResponse.fromMap,
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        EventNameFilterResponse.fromMap,
      ),
    );
  }
}
