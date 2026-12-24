// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_openai_api_keys_openai_api_key_model.dart';

class const GetAgentPlatformOpenaiApiKeysOpenaiApiKey({
  /// Timestamp when the API Key was created
  required final pulumi.Input<String> createdAt,

  /// Created By user ID for the API Key
  required final pulumi.Input<String> createdBy,

  /// Deleted At timestamp for the API Key
  required final pulumi.Input<String> deletedAt,

  /// List of models associated with the API Key
  required final pulumi.Input<
    List<GetAgentPlatformOpenaiApiKeysOpenaiApiKeyModel>
  >
  models,

  /// Name of the API Key
  required final pulumi.Input<String> name,

  /// Updated At timestamp for the API Key
  required final pulumi.Input<String> updatedAt,

  /// OpenAI API Key Uuid
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'createdBy': createdBy,
      'deletedAt': deletedAt,
      'models':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformOpenaiApiKeysOpenaiApiKeyModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformOpenaiApiKeysOpenaiApiKeyModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'updatedAt': updatedAt,
      'uuid': uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      deletedAt: pulumi.decodeInput(map['deletedAt'], pulumi.decodeString),
      models: pulumi.decodeInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformOpenaiApiKeysOpenaiApiKeyModel.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
