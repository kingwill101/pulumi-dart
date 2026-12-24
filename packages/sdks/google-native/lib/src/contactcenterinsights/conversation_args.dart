// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_medium.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_call_metadata.dart';
import 'google_cloud_contactcenterinsights_v1_conversation_data_source.dart';

/// {@template pulumi_contactcenterinsights_v1_conversation_args_doc}
/// The set of arguments for Conversation.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_v1_conversation_args_doc}
class const ConversationArgs({
  /// An opaque, user-specified string representing the human agent who handled the conversation.
  final pulumi.Input<String?>? agentId,

  /// Call-specific metadata.
  final pulumi.Input<
    GoogleCloudContactcenterinsightsV1ConversationCallMetadata?
  >?
  callMetadata,

  /// A unique ID for the new conversation. This ID will become the final component of the conversation's resource name. If no ID is specified, a server-generated ID will be used. This value should be 4-64 characters and must match the regular expression `^[a-z0-9-]{4,64}$`. Valid characters are `a-z-`
  final pulumi.Input<String?>? conversationId,

  /// The source of the audio and transcription for the conversation.
  final pulumi.Input<GoogleCloudContactcenterinsightsV1ConversationDataSource?>?
  dataSource,

  /// The time at which this conversation should expire. After this time, the conversation data and any associated analyses will be deleted.
  final pulumi.Input<String?>? expireTime,

  /// A map for the user to specify any custom fields. A maximum of 20 labels per conversation is allowed, with a maximum of 256 characters per entry.
  final pulumi.Input<Map<String, String>?>? labels,

  /// A user-specified language code for the conversation.
  final pulumi.Input<String?>? languageCode,
  final pulumi.Input<String?>? location,

  /// Immutable. The conversation medium, if unspecified will default to PHONE_CALL.
  final pulumi.Input<ConversationMedium?>? medium,

  /// Immutable. The resource name of the conversation. Format: projects/{project}/locations/{location}/conversations/{conversation}
  final pulumi.Input<String?>? name,

  /// Obfuscated user ID which the customer sent to us.
  final pulumi.Input<String?>? obfuscatedUserId,
  final pulumi.Input<String?>? project,

  /// The time at which the conversation started.
  final pulumi.Input<String?>? startTime,

  /// Input only. The TTL for this resource. If specified, then this TTL will be used to calculate the expire time.
  final pulumi.Input<String?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'callMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContactcenterinsightsV1ConversationCallMetadata,
            Map<String, dynamic>
          >(callMetadata, (value) => value.toMap()),
      'conversationId': ?conversationId,
      'dataSource':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContactcenterinsightsV1ConversationDataSource,
            Map<String, dynamic>
          >(dataSource, (value) => value.toMap()),
      'expireTime': ?expireTime,
      'labels': ?labels,
      'languageCode': ?languageCode,
      'location': ?location,
      'medium': ?pulumi.Input.mapOptionalInputValue<ConversationMedium, String>(
        medium,
        (value) => value.wireValue,
      ),
      'name': ?name,
      'obfuscatedUserId': ?obfuscatedUserId,
      'project': ?project,
      'startTime': ?startTime,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      callMetadata: pulumi.decodeOptionalObjectInput(
        map['callMetadata'],
        GoogleCloudContactcenterinsightsV1ConversationCallMetadata.fromMap,
      ),
      conversationId: pulumi.decodeOptionalInput(
        map['conversationId'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeOptionalObjectInput(
        map['dataSource'],
        GoogleCloudContactcenterinsightsV1ConversationDataSource.fromMap,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      medium: pulumi.decodeEnumOptionalInput(
        map['medium'],
        ConversationMedium.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      obfuscatedUserId: pulumi.decodeOptionalInput(
        map['obfuscatedUserId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
    );
  }
}
