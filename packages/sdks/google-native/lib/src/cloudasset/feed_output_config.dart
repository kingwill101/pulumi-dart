// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pubsub_destination.dart';

/// Output configuration for asset feed destination.
class const FeedOutputConfig({
  /// Destination on Pub/Sub.
  final pulumi.Input<PubsubDestination?>? pubsubDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsubDestination':
          ?pulumi.Input.mapOptionalInputValue<
            PubsubDestination,
            Map<String, dynamic>
          >(pubsubDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubDestination: pulumi.decodeOptionalObjectInput(
        map['pubsubDestination'],
        PubsubDestination.fromMap,
      ),
    );
  }
}
