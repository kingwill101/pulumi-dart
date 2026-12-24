// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentVersionsAgentVersionAttachedGuardrail({
  /// Whether the guardrail is deleted
  required final pulumi.Input<bool> isDeleted,

  /// Name of the guardrail
  required final pulumi.Input<String> name,

  /// Guardrail priority
  required final pulumi.Input<int> priority,

  /// Guardrail UUID
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDeleted': isDeleted,
      'name': name,
      'priority': priority,
      'uuid': uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDeleted: pulumi.decodeInput(map['isDeleted'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
