// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSfdcChannel.
class const GetSfdcChannelResult({
  /// The Channel topic defined by salesforce once an channel is opened
  final String? channelTopic,

  /// Time when the channel is created
  final String? createTime,

  /// Time when the channel was deleted. Empty if not deleted.
  final String? deleteTime,

  /// The description for this channel
  final String? description,

  /// Client level unique name/alias to easily reference a channel.
  final String? displayName,

  /// Indicated if a channel has any active integrations referencing it. Set to false when the channel is created, and set to true if there is any integration published with the channel configured in it.
  final bool? isActive,

  /// Last sfdc messsage replay id for channel
  final String? lastReplayId,

  /// Resource name of the SFDC channel projects/{project}/locations/{location}/sfdcInstances/{sfdc_instance}/sfdcChannels/{sfdc_channel}.
  final String? name,

  /// Time when the channel was last updated
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelTopic': ?channelTopic,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'displayName': ?displayName,
      'isActive': ?isActive,
      'lastReplayId': ?lastReplayId,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelTopic: pulumi.decodeOptional(
        map['channelTopic'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      isActive: pulumi.decodeOptional(map['isActive'], pulumi.decodeBool),
      lastReplayId: pulumi.decodeOptional(
        map['lastReplayId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
