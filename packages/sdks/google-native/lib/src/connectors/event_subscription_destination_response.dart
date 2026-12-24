// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'end_point_response.dart';

/// Message for EventSubscription Destination to act on receiving an event
class const EventSubscriptionDestinationResponse({
  /// OPTION 1: Hit an endpoint when we receive an event.
  required final pulumi.Input<EndPointResponse> endpoint,

  /// Service account needed for runtime plane to trigger IP workflow.
  required final pulumi.Input<String> serviceAccount,

  /// type of the destination
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint':
          pulumi.Input.mapInputValue<EndPointResponse, Map<String, dynamic>>(
            endpoint,
            (value) => value.toMap(),
          ),
      'serviceAccount': serviceAccount,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeObjectInput(
        map['endpoint'],
        EndPointResponse.fromMap,
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
