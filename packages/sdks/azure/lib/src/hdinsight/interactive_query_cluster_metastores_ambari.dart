// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterMetastoresAmbari({
  /// The external Hive metastore's existing SQL database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseName,

  /// The external Ambari metastore's existing SQL server admin password. Changing this forces a new resource to be created.
  required final pulumi.Input<String> password,

  /// The fully-qualified domain name (FQDN) of the SQL server to use for the external Ambari metastore. Changing this forces a new resource to be created.
  required final pulumi.Input<String> server,

  /// The external Ambari metastore's existing SQL server admin username. Changing this forces a new resource to be created.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'password': password,
      'server': server,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
