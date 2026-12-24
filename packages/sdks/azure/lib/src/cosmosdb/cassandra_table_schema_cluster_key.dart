// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CassandraTableSchemaClusterKey({
  /// Name of the cluster key to be created.
  required final pulumi.Input<String> name,

  /// Order of the key. Currently supported values are `Asc` and `Desc`.
  required final pulumi.Input<String> orderBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'orderBy': orderBy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orderBy: pulumi.decodeInput(map['orderBy'], pulumi.decodeString),
    );
  }
}
