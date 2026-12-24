// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyDefinitionTemplateLinkedPrincipal({
  /// Entity ID of the principal.
  required final pulumi.Input<String> entityId,

  /// Entity type of the principal.
  required final pulumi.Input<String> entityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entityId': entityId, 'entityType': entityType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
    );
  }
}
