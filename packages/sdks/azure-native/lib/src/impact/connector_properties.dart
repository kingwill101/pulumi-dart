// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the Connector.
class const ConnectorProperties({
  /// connector type
  required final pulumi.Input<dynamic> connectorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectorType': connectorType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorType: pulumi.decodeInput(map['connectorType'], (value) => value),
    );
  }
}
