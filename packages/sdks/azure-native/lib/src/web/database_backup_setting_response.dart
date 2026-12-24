// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database backup settings.
class const DatabaseBackupSettingResponse({
  /// Contains a connection string to a database which is being backed up or restored. If the restore should happen to a new database, the database name inside is the new one.
  final pulumi.Input<String?>? connectionString,

  /// Contains a connection string name that is linked to the SiteConfig.ConnectionStrings.
  /// This is used during restore with overwrite connection strings options.
  final pulumi.Input<String?>? connectionStringName,

  /// Database type (e.g. SqlAzure / MySql).
  required final pulumi.Input<String> databaseType,
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'connectionStringName': ?connectionStringName,
      'databaseType': databaseType,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      connectionStringName: pulumi.decodeOptionalInput(
        map['connectionStringName'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeInput(
        map['databaseType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
