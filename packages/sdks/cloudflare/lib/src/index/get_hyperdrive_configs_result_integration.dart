// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHyperdriveConfigsResultIntegration({
  /// The database name to use when connecting. Defaults to `postgres` for PostgreSQL and `mysql` for MySQL.
  required final pulumi.Input<String> customDatabaseName,

  /// The name of the PlanetScale database branch.
  required final pulumi.Input<String> databaseBranchName,

  /// The name of the PlanetScale database.
  required final pulumi.Input<String> databaseName,

  /// The database integration provider used by this operation.
  /// Available values: "planetscale".
  required final pulumi.Input<String> hyperdriveConfigProvider,

  /// The name of the PlanetScale organization.
  required final pulumi.Input<String> organizationName,

  /// Specifies the URL scheme used to connect to your origin database.
  /// Available values: "postgres", "postgresql", "mysql".
  required final pulumi.Input<String> scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDatabaseName': customDatabaseName,
      'databaseBranchName': databaseBranchName,
      'databaseName': databaseName,
      'hyperdriveConfigProvider': hyperdriveConfigProvider,
      'organizationName': organizationName,
      'scheme': scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDatabaseName: pulumi.decodeInput(
        map['customDatabaseName'],
        pulumi.decodeString,
      ),
      databaseBranchName: pulumi.decodeInput(
        map['databaseBranchName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      hyperdriveConfigProvider: pulumi.decodeInput(
        map['hyperdriveConfigProvider'],
        pulumi.decodeString,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
    );
  }
}
