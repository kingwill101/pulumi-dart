// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'room_message_review_handler.dart';

/// Input properties used for looking up and filtering Room resources.
class const RoomState({
  /// ARN of the Room.
  final pulumi.Input<String?>? arn,

  /// List of Logging Configuration
  /// ARNs to attach to the room.
  final pulumi.Input<List<String>?>? loggingConfigurationIdentifiers,

  /// Maximum number of characters in a single
  /// message. Messages are expected to be UTF-8 encoded and this limit applies
  /// specifically to rune/code-point count, not number of bytes.
  final pulumi.Input<int?>? maximumMessageLength,

  /// Maximum number of messages per
  /// second that can be sent to the room (by all clients).
  final pulumi.Input<int?>? maximumMessageRatePerSecond,

  /// Configuration information for optional
  /// review of messages.
  final pulumi.Input<RoomMessageReviewHandler?>? messageReviewHandler,

  /// Room name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'loggingConfigurationIdentifiers': ?loggingConfigurationIdentifiers,
      'maximumMessageLength': ?maximumMessageLength,
      'maximumMessageRatePerSecond': ?maximumMessageRatePerSecond,
      'messageReviewHandler':
          ?pulumi.Input.mapOptionalInputValue<
            RoomMessageReviewHandler,
            Map<String, dynamic>
          >(messageReviewHandler, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      loggingConfigurationIdentifiers: pulumi.decodeOptionalInput(
        map['loggingConfigurationIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maximumMessageLength: pulumi.decodeOptionalInput(
        map['maximumMessageLength'],
        pulumi.decodeInt,
      ),
      maximumMessageRatePerSecond: pulumi.decodeOptionalInput(
        map['maximumMessageRatePerSecond'],
        pulumi.decodeInt,
      ),
      messageReviewHandler: pulumi.decodeOptionalObjectInput(
        map['messageReviewHandler'],
        RoomMessageReviewHandler.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
