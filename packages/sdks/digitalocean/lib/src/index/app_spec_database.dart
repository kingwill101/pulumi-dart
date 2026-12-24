// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecDatabase({
  /// The name of the underlying DigitalOcean DBaaS cluster. This is required for production databases. For dev databases, if `clusterName` is not set, a new cluster will be provisioned.
  final pulumi.Input<String?>? clusterName,

  /// The name of the MySQL or PostgreSQL database to configure.
  final pulumi.Input<String?>? dbName,

  /// The name of the MySQL or PostgreSQL user to configure.
  ///
  /// This resource supports customized create timeouts. The default timeout is 30 minutes.
  final pulumi.Input<String?>? dbUser,

  /// The database engine to use (`MYSQL`, `PG`, `REDIS`, `MONGODB`, `KAFKA`, or `OPENSEARCH`).
  final pulumi.Input<String?>? engine,

  /// The name of the component.
  final pulumi.Input<String?>? name,

  /// Whether this is a production or dev database.
  final pulumi.Input<bool?>? production,

  /// The version of the database engine.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'dbName': ?dbName,
      'dbUser': ?dbUser,
      'engine': ?engine,
      'name': ?name,
      'production': ?production,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      dbUser: pulumi.decodeOptionalInput(map['dbUser'], pulumi.decodeString),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      production: pulumi.decodeOptionalInput(
        map['production'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
