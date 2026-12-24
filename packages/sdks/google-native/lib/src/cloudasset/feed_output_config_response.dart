// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pubsub_destination_response.dart';

/// Output configuration for asset feed destination.
class const FeedOutputConfigResponse({
  /// Destination on Pub/Sub.
  required final pulumi.Input<PubsubDestinationResponse> pubsubDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsubDestination':
          pulumi.Input.mapInputValue<
            PubsubDestinationResponse,
            Map<String, dynamic>
          >(pubsubDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubDestination: pulumi.decodeObjectInput(
        map['pubsubDestination'],
        PubsubDestinationResponse.fromMap,
      ),
    );
  }
}
