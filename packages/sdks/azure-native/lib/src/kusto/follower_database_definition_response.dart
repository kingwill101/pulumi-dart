// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_level_sharing_properties_response.dart';

/// A class representing follower database request.
class const FollowerDatabaseDefinitionResponse({
  /// Resource name of the attached database configuration in the follower cluster.
  required final pulumi.Input<String> attachedDatabaseConfigurationName,

  /// Resource id of the cluster that follows a database owned by this cluster.
  required final pulumi.Input<String> clusterResourceId,

  /// The database name owned by this cluster that was followed. * in case following all databases.
  required final pulumi.Input<String> databaseName,

  /// The origin of the following setup.
  required final pulumi.Input<String> databaseShareOrigin,

  /// Table level sharing specifications
  required final pulumi.Input<TableLevelSharingPropertiesResponse>
  tableLevelSharingProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseConfigurationName': attachedDatabaseConfigurationName,
      'clusterResourceId': clusterResourceId,
      'databaseName': databaseName,
      'databaseShareOrigin': databaseShareOrigin,
      'tableLevelSharingProperties':
          pulumi.Input.mapInputValue<
            TableLevelSharingPropertiesResponse,
            Map<String, dynamic>
          >(tableLevelSharingProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseConfigurationName: pulumi.decodeInput(
        map['attachedDatabaseConfigurationName'],
        pulumi.decodeString,
      ),
      clusterResourceId: pulumi.decodeInput(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseShareOrigin: pulumi.decodeInput(
        map['databaseShareOrigin'],
        pulumi.decodeString,
      ),
      tableLevelSharingProperties: pulumi.decodeObjectInput(
        map['tableLevelSharingProperties'],
        TableLevelSharingPropertiesResponse.fromMap,
      ),
    );
  }
}
