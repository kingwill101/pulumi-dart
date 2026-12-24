// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pubsub_response.dart';

/// Represents the transport intermediaries created for the trigger to deliver events.
class const TransportResponse({
  /// The Pub/Sub topic and subscription used by Eventarc as a transport intermediary.
  required final pulumi.Input<PubsubResponse> pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          pulumi.Input.mapInputValue<PubsubResponse, Map<String, dynamic>>(
            pubsub,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeObjectInput(map['pubsub'], PubsubResponse.fromMap),
    );
  }
}
