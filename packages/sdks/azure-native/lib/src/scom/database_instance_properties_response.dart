// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of database instance
class const DatabaseInstancePropertiesResponse({
  /// Fully qualified domain name of existing database instance
  required final pulumi.Input<String> databaseFqdn,

  /// Resource Id of existing database instance
  final pulumi.Input<String?>? databaseInstanceId,

  /// Resource Id of warehouse database on database instance
  required final pulumi.Input<String> dwDatabaseId,

  /// Name of warehouse database on database instance
  required final pulumi.Input<String> dwDatabaseName,

  /// Resource Id of operational database on database instance
  required final pulumi.Input<String> operationalDatabaseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseFqdn': databaseFqdn,
      'databaseInstanceId': ?databaseInstanceId,
      'dwDatabaseId': dwDatabaseId,
      'dwDatabaseName': dwDatabaseName,
      'operationalDatabaseId': operationalDatabaseId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseFqdn: pulumi.decodeInput(
        map['databaseFqdn'],
        pulumi.decodeString,
      ),
      databaseInstanceId: pulumi.decodeOptionalInput(
        map['databaseInstanceId'],
        pulumi.decodeString,
      ),
      dwDatabaseId: pulumi.decodeInput(
        map['dwDatabaseId'],
        pulumi.decodeString,
      ),
      dwDatabaseName: pulumi.decodeInput(
        map['dwDatabaseName'],
        pulumi.decodeString,
      ),
      operationalDatabaseId: pulumi.decodeInput(
        map['operationalDatabaseId'],
        pulumi.decodeString,
      ),
    );
  }
}
