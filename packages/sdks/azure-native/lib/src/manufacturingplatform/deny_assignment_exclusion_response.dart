// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to Deny Assignment Exclusions
class const DenyAssignmentExclusionResponse({
  /// Object Id of Identity
  required final pulumi.Input<String> id,

  /// Type of Identity
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
