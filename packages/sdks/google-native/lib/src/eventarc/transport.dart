// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pubsub.dart';

/// Represents the transport intermediaries created for the trigger to deliver events.
class const Transport({
  /// The Pub/Sub topic and subscription used by Eventarc as a transport intermediary.
  final pulumi.Input<Pubsub?>? pubsub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsub':
          ?pulumi.Input.mapOptionalInputValue<Pubsub, Map<String, dynamic>>(
            pubsub,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsub: pulumi.decodeOptionalObjectInput(map['pubsub'], Pubsub.fromMap),
    );
  }
}
