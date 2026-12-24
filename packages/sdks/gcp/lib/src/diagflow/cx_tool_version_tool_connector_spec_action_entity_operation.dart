// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxToolVersionToolConnectorSpecActionEntityOperation({
  /// ID of the entity.
  required final pulumi.Input<String> entityId,

  /// The operation to perform on the entity.
  /// Possible values are: `LIST`, `CREATE`, `UPDATE`, `DELETE`, `GET`.
  required final pulumi.Input<String> operation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entityId': entityId, 'operation': operation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
    );
  }
}
