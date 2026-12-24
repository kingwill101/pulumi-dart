// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentAnthropicApiKey({
  /// Timestamp when the API Key was created
  required final pulumi.Input<String> createdAt,

  /// Created By user ID for the API Key
  final pulumi.Input<String?>? createdBy,

  /// Deleted At timestamp for the API Key
  required final pulumi.Input<String> deletedAt,

  /// Name of the API Key
  final pulumi.Input<String?>? name,

  /// Updated At timestamp for the API Key
  required final pulumi.Input<String> updatedAt,

  /// API Key value
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'createdBy': ?createdBy,
      'deletedAt': deletedAt,
      'name': ?name,
      'updatedAt': updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      deletedAt: pulumi.decodeInput(map['deletedAt'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
