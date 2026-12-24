// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_system_properties_db_home_database_properties.dart';

class const DbSystemPropertiesDbHomeDatabase({
  /// The password for the default ADMIN user.
  required final pulumi.Input<String> adminPassword,

  /// The character set for the database. The default is AL32UTF8.
  final pulumi.Input<String?>? characterSet,

  /// (Output)
  /// The date and time that the Database was created.
  final pulumi.Input<String?>? createTime,

  /// The database ID of the Database.
  required final pulumi.Input<String> databaseId,

  /// The name of the DbHome resource associated with the Database.
  final pulumi.Input<String?>? dbHomeName,

  /// The database name. The name must begin with an alphabetic character and can
  /// contain a maximum of eight alphanumeric characters. Special characters are
  /// not permitted.
  final pulumi.Input<String?>? dbName,

  /// The DB_UNIQUE_NAME of the Oracle Database being backed up.
  final pulumi.Input<String?>? dbUniqueName,

  /// The GCP Oracle zone where the Database is created.
  final pulumi.Input<String?>? gcpOracleZone,

  /// (Output)
  /// Identifier. The name of the Database resource in the following format:
  /// projects/{project}/locations/{region}/databases/{database}
  final pulumi.Input<String?>? name,

  /// The national character set for the database. The default is AL16UTF16.
  final pulumi.Input<String?>? ncharacterSet,

  /// (Output)
  /// HTTPS link to OCI resources exposed to Customer via UI Interface.
  final pulumi.Input<String?>? ociUrl,

  /// (Output)
  /// The Status of Operations Insights for this Database.
  /// Possible values:
  /// ENABLING
  /// ENABLED
  /// DISABLING
  /// NOT_ENABLED
  /// FAILED_ENABLING
  /// FAILED_DISABLING
  final pulumi.Input<String?>? opsInsightsStatus,

  /// The ID of the pluggable database associated with Database. The ID must be unique within the project and location.
  final pulumi.Input<String?>? pluggableDatabaseId,

  /// The pluggable dataabse associated with the Database. The name must begin with an alphabetic character and can contain a maximum of thirty alphanumeric characters.
  final pulumi.Input<String?>? pluggableDatabaseName,

  /// The properties of a Database.
  /// Structure is documented below.
  final pulumi.Input<DbSystemPropertiesDbHomeDatabaseProperties?>? properties,

  /// The TDE wallet password for the database.
  final pulumi.Input<String?>? tdeWalletPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': adminPassword,
      'characterSet': ?characterSet,
      'createTime': ?createTime,
      'databaseId': databaseId,
      'dbHomeName': ?dbHomeName,
      'dbName': ?dbName,
      'dbUniqueName': ?dbUniqueName,
      'gcpOracleZone': ?gcpOracleZone,
      'name': ?name,
      'ncharacterSet': ?ncharacterSet,
      'ociUrl': ?ociUrl,
      'opsInsightsStatus': ?opsInsightsStatus,
      'pluggableDatabaseId': ?pluggableDatabaseId,
      'pluggableDatabaseName': ?pluggableDatabaseName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DbSystemPropertiesDbHomeDatabaseProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'tdeWalletPassword': ?tdeWalletPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      characterSet: pulumi.decodeOptionalInput(
        map['characterSet'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      dbHomeName: pulumi.decodeOptionalInput(
        map['dbHomeName'],
        pulumi.decodeString,
      ),
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      dbUniqueName: pulumi.decodeOptionalInput(
        map['dbUniqueName'],
        pulumi.decodeString,
      ),
      gcpOracleZone: pulumi.decodeOptionalInput(
        map['gcpOracleZone'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ncharacterSet: pulumi.decodeOptionalInput(
        map['ncharacterSet'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptionalInput(map['ociUrl'], pulumi.decodeString),
      opsInsightsStatus: pulumi.decodeOptionalInput(
        map['opsInsightsStatus'],
        pulumi.decodeString,
      ),
      pluggableDatabaseId: pulumi.decodeOptionalInput(
        map['pluggableDatabaseId'],
        pulumi.decodeString,
      ),
      pluggableDatabaseName: pulumi.decodeOptionalInput(
        map['pluggableDatabaseName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DbSystemPropertiesDbHomeDatabaseProperties.fromMap,
      ),
      tdeWalletPassword: pulumi.decodeOptionalInput(
        map['tdeWalletPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
