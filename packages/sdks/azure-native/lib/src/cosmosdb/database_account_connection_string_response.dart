// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection string for the Cosmos DB account
class const DatabaseAccountConnectionStringResponse({
  /// Value of the connection string
  required final pulumi.Input<String> connectionString,

  /// Description of the connection string
  required final pulumi.Input<String> description,

  /// Kind of the connection string key
  required final pulumi.Input<String> keyKind,

  /// Type of the connection string
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': connectionString,
      'description': description,
      'keyKind': keyKind,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      keyKind: pulumi.decodeInput(map['keyKind'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
