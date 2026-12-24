// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_target_target_identifier_target_id.dart';

class const ScopeTargetTargetIdentifier({
  /// Identifier for a target, which is currently always an account ID.
  required final pulumi.Input<ScopeTargetTargetIdentifierTargetId> targetId,

  /// Type of a target. A target type is currently always `ACCOUNT`.
  required final pulumi.Input<String> targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetId':
          pulumi.Input.mapInputValue<
            ScopeTargetTargetIdentifierTargetId,
            Map<String, dynamic>
          >(targetId, (value) => value.toMap()),
      'targetType': targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetId: pulumi.decodeObjectInput(
        map['targetId'],
        ScopeTargetTargetIdentifierTargetId.fromMap,
      ),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
    );
  }
}
