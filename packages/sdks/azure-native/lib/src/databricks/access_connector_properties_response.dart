// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessConnectorPropertiesResponse({
  /// Provisioning status of the Access Connector.
  required final pulumi.Input<String> provisioningState,

  /// List of workspaces referring this Access Connector.
  required final pulumi.Input<List<String>> referedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'referedBy': referedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      referedBy: pulumi.decodeInput(
        map['referedBy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
