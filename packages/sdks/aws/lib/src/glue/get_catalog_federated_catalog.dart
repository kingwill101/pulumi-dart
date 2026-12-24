// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogFederatedCatalog({
  /// Name of the connection to the external metastore.
  required final pulumi.Input<String> connectionName,

  /// Type of connection used to access the federated catalog.
  required final pulumi.Input<String> connectionType,

  /// Unique identifier for the federated catalog.
  required final pulumi.Input<String> identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'connectionType': connectionType,
      'identifier': identifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
    );
  }
}
