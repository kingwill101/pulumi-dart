// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentPlatformAgentAgentGuardrail({
  /// Agent UUID for the Guardrail
  final pulumi.Input<String?>? agentUuid,

  /// Created At timestamp for the Guardrail
  final pulumi.Input<String?>? createdAt,

  /// Default response for the Guardrail
  final pulumi.Input<String?>? defaultResponse,

  /// Description of the Guardrail
  final pulumi.Input<String?>? description,

  /// Guardrail UUID
  final pulumi.Input<String?>? guardrailUuid,

  /// Indicates if the Guardrail is attached
  final pulumi.Input<bool?>? isAttached,

  /// Indicates if the Guardrail is default
  final pulumi.Input<bool?>? isDefault,

  /// Name of Guardrail
  final pulumi.Input<String?>? name,

  /// Priority of the Guardrail
  final pulumi.Input<int?>? priority,

  /// Type of the Guardrail
  final pulumi.Input<String?>? type,

  /// Updated At timestamp for the Guardrail
  final pulumi.Input<String?>? updatedAt,

  /// Guardrail UUID
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUuid': ?agentUuid,
      'createdAt': ?createdAt,
      'defaultResponse': ?defaultResponse,
      'description': ?description,
      'guardrailUuid': ?guardrailUuid,
      'isAttached': ?isAttached,
      'isDefault': ?isDefault,
      'name': ?name,
      'priority': ?priority,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUuid: pulumi.decodeOptionalInput(
        map['agentUuid'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      defaultResponse: pulumi.decodeOptionalInput(
        map['defaultResponse'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      guardrailUuid: pulumi.decodeOptionalInput(
        map['guardrailUuid'],
        pulumi.decodeString,
      ),
      isAttached: pulumi.decodeOptionalInput(
        map['isAttached'],
        pulumi.decodeBool,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
