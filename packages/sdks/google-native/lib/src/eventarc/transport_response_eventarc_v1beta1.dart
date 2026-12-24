// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pubsub_response_eventarc_v1beta1.dart';

/// Represents the transport intermediaries created for the trigger in order to deliver events.
class const TransportResponseEventarcV1beta1({
  /// The Pub/Sub topic and subscription used by Eventarc as delivery intermediary.
  required final pulumi.Input<PubsubResponseEventarcV1beta1> pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          pulumi.Input.mapInputValue<
            PubsubResponseEventarcV1beta1,
            Map<String, dynamic>
          >(pubsub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeObjectInput(
        map['pubsub'],
        PubsubResponseEventarcV1beta1.fromMap,
      ),
    );
  }
}
