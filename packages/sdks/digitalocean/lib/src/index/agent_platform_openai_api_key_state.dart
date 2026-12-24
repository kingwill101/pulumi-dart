// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_openai_api_key_model.dart';

/// Input properties used for looking up and filtering AgentPlatformOpenaiApiKey resources.
class const AgentPlatformOpenaiApiKeyState({
  /// The OpenAI API key. This value is stored in state; use `apiKeyWo` to avoid that.
  final pulumi.Input<String?>? apiKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The OpenAI API key as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? apiKeyWo,

  /// Version of `apiKeyWo`. Change this value to update the key.
  final pulumi.Input<int?>? apiKeyWoVersion,

  /// When the API key was created.
  final pulumi.Input<String?>? createdAt,

  /// Who created the API key.
  final pulumi.Input<String?>? createdBy,

  /// When the API key was deleted.
  final pulumi.Input<String?>? deletedAt,

  /// Models associated with the OpenAI API key
  final pulumi.Input<List<AgentPlatformOpenaiApiKeyModel>?>? models,

  /// A name for the API key.
  final pulumi.Input<String?>? name,

  /// When the API key was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The UUID of the API key.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeyWo': ?apiKeyWo,
      'apiKeyWoVersion': ?apiKeyWoVersion,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'deletedAt': ?deletedAt,
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformOpenaiApiKeyModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformOpenaiApiKeyModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiKeyWo: pulumi.decodeOptionalInput(
        map['apiKeyWo'],
        pulumi.decodeString,
      ),
      apiKeyWoVersion: pulumi.decodeOptionalInput(
        map['apiKeyWoVersion'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      deletedAt: pulumi.decodeOptionalInput(
        map['deletedAt'],
        pulumi.decodeString,
      ),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformOpenaiApiKeyModel.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
