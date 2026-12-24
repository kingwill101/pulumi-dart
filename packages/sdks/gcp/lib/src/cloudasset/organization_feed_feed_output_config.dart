// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_feed_feed_output_config_pubsub_destination.dart';

class const OrganizationFeedFeedOutputConfig({
  /// Destination on Cloud Pubsub.
  /// Structure is documented below.
  required final pulumi.Input<OrganizationFeedFeedOutputConfigPubsubDestination>
  pubsubDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsubDestination':
          pulumi.Input.mapInputValue<
            OrganizationFeedFeedOutputConfigPubsubDestination,
            Map<String, dynamic>
          >(pubsubDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubDestination: pulumi.decodeObjectInput(
        map['pubsubDestination'],
        OrganizationFeedFeedOutputConfigPubsubDestination.fromMap,
      ),
    );
  }
}
