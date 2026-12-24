// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'chat_engine_chat_engine_config.dart';
import 'chat_engine_common_config.dart';

/// {@template pulumi_discoveryengine_chat_engine_chat_engine_args_doc}
/// The set of arguments for ChatEngine.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_chat_engine_chat_engine_args_doc}
class const ChatEngineArgs({
  /// Configurations for a chat Engine.
  /// Structure is documented below.
  required final pulumi.Input<ChatEngineChatEngineConfig> chatEngineConfig,

  /// The collection ID.
  required final pulumi.Input<String> collectionId,

  /// Common config spec that specifies the metadata of the engine.
  /// Structure is documented below.
  final pulumi.Input<ChatEngineCommonConfig?>? commonConfig,

  /// The data stores associated with this engine. Multiple DataStores in the same Collection can be associated here. All listed DataStores must be `SOLUTION_TYPE_CHAT`.
  required final pulumi.Input<List<String>> dataStoreIds,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the engine. Should be human readable. UTF-8 encoded string with limit of 1024 characters.
  required final pulumi.Input<String> displayName,

  /// The ID to use for chat engine.
  required final pulumi.Input<String> engineId,

  /// The industry vertical that the chat engine registers. Vertical on Engine has to match vertical of the DataStore linked to the engine.
  /// Default value is `GENERIC`.
  /// Possible values are: `GENERIC`.
  final pulumi.Input<String?>? industryVertical,

  /// Location.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatEngineConfig':
          pulumi.Input.mapInputValue<
            ChatEngineChatEngineConfig,
            Map<String, dynamic>
          >(chatEngineConfig, (value) => value.toMap()),
      'collectionId': collectionId,
      'commonConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ChatEngineCommonConfig,
            Map<String, dynamic>
          >(commonConfig, (value) => value.toMap()),
      'dataStoreIds': dataStoreIds,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'engineId': engineId,
      'industryVertical': ?industryVertical,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatEngineConfig: pulumi.decodeObjectInput(
        map['chatEngineConfig'],
        ChatEngineChatEngineConfig.fromMap,
      ),
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      commonConfig: pulumi.decodeOptionalObjectInput(
        map['commonConfig'],
        ChatEngineCommonConfig.fromMap,
      ),
      dataStoreIds: pulumi.decodeInput(
        map['dataStoreIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      engineId: pulumi.decodeInput(map['engineId'], pulumi.decodeString),
      industryVertical: pulumi.decodeOptionalInput(
        map['industryVertical'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
