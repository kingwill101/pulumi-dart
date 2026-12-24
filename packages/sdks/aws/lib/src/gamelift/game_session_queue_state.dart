// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'game_session_queue_player_latency_policy.dart';

/// Input properties used for looking up and filtering GameSessionQueue resources.
class const GameSessionQueueState({
  /// Game Session Queue ARN.
  final pulumi.Input<String?>? arn,

  /// Information to be added to all events that are related to this game session queue.
  final pulumi.Input<String?>? customEventData,

  /// List of fleet/alias ARNs used by session queue for placing game sessions.
  final pulumi.Input<List<String>?>? destinations,

  /// Name of the session queue.
  final pulumi.Input<String?>? name,

  /// SNS topic ARN that is set up to receive game session placement notifications.
  final pulumi.Input<String?>? notificationTarget,

  /// One or more policies used to choose fleet based on player latency. See below.
  final pulumi.Input<List<GameSessionQueuePlayerLatencyPolicy>?>?
  playerLatencyPolicies,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Maximum time a game session request can remain in the queue.
  final pulumi.Input<int?>? timeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'customEventData': ?customEventData,
      'destinations': ?destinations,
      'name': ?name,
      'notificationTarget': ?notificationTarget,
      'playerLatencyPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GameSessionQueuePlayerLatencyPolicy>,
            List<Map<String, dynamic>>
          >(
            playerLatencyPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GameSessionQueuePlayerLatencyPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeoutInSeconds': ?timeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      customEventData: pulumi.decodeOptionalInput(
        map['customEventData'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationTarget: pulumi.decodeOptionalInput(
        map['notificationTarget'],
        pulumi.decodeString,
      ),
      playerLatencyPolicies: pulumi.decodeOptionalInput(
        map['playerLatencyPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GameSessionQueuePlayerLatencyPolicy.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
