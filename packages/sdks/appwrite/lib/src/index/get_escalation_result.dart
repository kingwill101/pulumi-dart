import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_escalation_step.dart';

/// Result data returned by getEscalation.
class const GetEscalationResult({
  final String? createdAt,
  final String? id,
  final String? name,
  final String? organizationId,
  final int? repeat,
  final List<GetEscalationStep>? steps,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'organizationId': ?organizationId,
      'repeat': ?repeat,
      'steps': ?switch (steps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEscalationStep, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptional(
        map['organizationId'],
        pulumi.decodeString,
      ),
      repeat: pulumi.decodeOptional(map['repeat'], pulumi.decodeInt),
      steps: pulumi.decodeOptional(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, GetEscalationStep.fromMap),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
