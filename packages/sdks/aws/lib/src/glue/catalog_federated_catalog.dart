// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CatalogFederatedCatalog({
  /// Name of the connection to the external metastore.
  final pulumi.Input<String?>? connectionName,

  /// Type of connection used to access the federated catalog.
  final pulumi.Input<String?>? connectionType,

  /// Unique identifier for the federated catalog.
  final pulumi.Input<String?>? identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'connectionType': ?connectionType,
      'identifier': ?identifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
    );
  }
}
