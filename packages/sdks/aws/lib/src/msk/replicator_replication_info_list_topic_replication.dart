// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_replication_info_list_topic_replication_starting_position.dart';
import 'replicator_replication_info_list_topic_replication_topic_name_configuration.dart';

class const ReplicatorReplicationInfoListTopicReplication({
  /// Whether to periodically configure remote topic ACLs to match their corresponding upstream topics.
  final pulumi.Input<bool?>? copyAccessControlListsForTopics,

  /// Whether to periodically configure remote topics to match their corresponding upstream topics.
  final pulumi.Input<bool?>? copyTopicConfigurations,

  /// Whether to periodically check for new topics and partitions.
  final pulumi.Input<bool?>? detectAndCopyNewTopics,

  /// Configuration for specifying the position in the topics to start replicating from. See `startingPosition` Block below.
  final pulumi.Input<
    ReplicatorReplicationInfoListTopicReplicationStartingPosition?
  >?
  startingPosition,

  /// Configuration for specifying replicated topic names should be the same as their corresponding upstream topics or prefixed with source cluster alias. See `topicNameConfiguration` Block below.
  final pulumi.Input<
    ReplicatorReplicationInfoListTopicReplicationTopicNameConfiguration?
  >?
  topicNameConfiguration,

  /// List of regular expression patterns indicating the topics that should not be replica.
  final pulumi.Input<List<String>?>? topicsToExcludes,

  /// List of regular expression patterns indicating the topics to copy.
  required final pulumi.Input<List<String>> topicsToReplicates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyAccessControlListsForTopics': ?copyAccessControlListsForTopics,
      'copyTopicConfigurations': ?copyTopicConfigurations,
      'detectAndCopyNewTopics': ?detectAndCopyNewTopics,
      'startingPosition':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorReplicationInfoListTopicReplicationStartingPosition,
            Map<String, dynamic>
          >(startingPosition, (value) => value.toMap()),
      'topicNameConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorReplicationInfoListTopicReplicationTopicNameConfiguration,
            Map<String, dynamic>
          >(topicNameConfiguration, (value) => value.toMap()),
      'topicsToExcludes': ?topicsToExcludes,
      'topicsToReplicates': topicsToReplicates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyAccessControlListsForTopics: pulumi.decodeOptionalInput(
        map['copyAccessControlListsForTopics'],
        pulumi.decodeBool,
      ),
      copyTopicConfigurations: pulumi.decodeOptionalInput(
        map['copyTopicConfigurations'],
        pulumi.decodeBool,
      ),
      detectAndCopyNewTopics: pulumi.decodeOptionalInput(
        map['detectAndCopyNewTopics'],
        pulumi.decodeBool,
      ),
      startingPosition: pulumi.decodeOptionalObjectInput(
        map['startingPosition'],
        ReplicatorReplicationInfoListTopicReplicationStartingPosition.fromMap,
      ),
      topicNameConfiguration: pulumi.decodeOptionalObjectInput(
        map['topicNameConfiguration'],
        ReplicatorReplicationInfoListTopicReplicationTopicNameConfiguration
            .fromMap,
      ),
      topicsToExcludes: pulumi.decodeOptionalInput(
        map['topicsToExcludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      topicsToReplicates: pulumi.decodeInput(
        map['topicsToReplicates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
