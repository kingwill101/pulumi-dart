// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection string for the mongo cluster
class const ConnectionStringResponse({
  /// Value of the connection string
  required final pulumi.Input<String> connectionString,

  /// Description of the connection string
  required final pulumi.Input<String> description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': connectionString,
      'description': description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
    );
  }
}
