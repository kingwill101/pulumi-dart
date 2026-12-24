// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_openai_api_key_model.dart';

/// Result data returned by getAgentPlatformOpenaiApiKey.
class const GetAgentPlatformOpenaiApiKeyResult({
  final String? createdAt,
  final String? createdBy,
  final String? deletedAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAgentPlatformOpenaiApiKeyModel>? models,
  final String? name,
  final String? updatedAt,
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'deletedAt': ?deletedAt,
      'id': ?id,
      'models': ?switch (models) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformOpenaiApiKeyModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      deletedAt: pulumi.decodeOptional(map['deletedAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      models: pulumi.decodeOptional(
        map['models'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformOpenaiApiKeyModel.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
