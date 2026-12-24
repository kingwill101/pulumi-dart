// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A class representing follower database request.
class const FollowerDatabaseDefinitionResponse({
  /// Resource name of the attached database configuration in the follower cluster.
  required final pulumi.Input<String> attachedDatabaseConfigurationName,

  /// The database name owned by this cluster that was followed. * in case following all databases.
  required final pulumi.Input<String> databaseName,

  /// Resource id of the cluster that follows a database owned by this cluster.
  required final pulumi.Input<String> kustoPoolResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseConfigurationName': attachedDatabaseConfigurationName,
      'databaseName': databaseName,
      'kustoPoolResourceId': kustoPoolResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseConfigurationName: pulumi.decodeInput(
        map['attachedDatabaseConfigurationName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      kustoPoolResourceId: pulumi.decodeInput(
        map['kustoPoolResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
