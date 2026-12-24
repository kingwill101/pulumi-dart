// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attached_database_configuration_sharing.dart';

/// Input properties used for looking up and filtering AttachedDatabaseConfiguration resources.
class const AttachedDatabaseConfigurationState({
  /// The list of databases from the `clusterResourceId` which are currently attached to the cluster.
  final pulumi.Input<List<String>?>? attachedDatabaseNames,

  /// The resource id of the cluster where the databases you would like to attach reside.
  final pulumi.Input<String?>? clusterId,

  /// Specifies the name of the Kusto Cluster for which the configuration will be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterName,
  final pulumi.Input<String?>? clusterResourceId,

  /// The name of the database which you would like to attach, use * if you want to follow all current and future databases. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseName,

  /// The database name to use for the attached database instead of using the original database name. Relevant only when attaching to a specific database.
  final pulumi.Input<String?>? databaseNameOverride,

  /// Adds a prefix to the attached databases name. When following an entire cluster, that prefix would be added to all of the databases original names from leader cluster.
  ///
  /// &gt; **Note:** Exactly one of  `databaseNameOverride` and `databaseNamePrefix` can be specified.
  final pulumi.Input<String?>? databaseNamePrefix,

  /// The default principals modification kind. Valid values are: `None` (default), `Replace` and `Union`. Defaults to `None`.
  final pulumi.Input<String?>? defaultPrincipalModificationKind,

  /// Specifies the location of the Kusto Cluster for which the configuration will be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Kusto Attached Database Configuration to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the resource group of the Kusto Cluster for which the configuration will be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `sharing` block as defined below.
  final pulumi.Input<AttachedDatabaseConfigurationSharing?>? sharing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedDatabaseNames': ?attachedDatabaseNames,
      'clusterId': ?clusterId,
      'clusterName': ?clusterName,
      'clusterResourceId': ?clusterResourceId,
      'databaseName': ?databaseName,
      'databaseNameOverride': ?databaseNameOverride,
      'databaseNamePrefix': ?databaseNamePrefix,
      'defaultPrincipalModificationKind': ?defaultPrincipalModificationKind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sharing':
          ?pulumi.Input.mapOptionalInputValue<
            AttachedDatabaseConfigurationSharing,
            Map<String, dynamic>
          >(sharing, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedDatabaseNames: pulumi.decodeOptionalInput(
        map['attachedDatabaseNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterResourceId: pulumi.decodeOptionalInput(
        map['clusterResourceId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseNameOverride: pulumi.decodeOptionalInput(
        map['databaseNameOverride'],
        pulumi.decodeString,
      ),
      databaseNamePrefix: pulumi.decodeOptionalInput(
        map['databaseNamePrefix'],
        pulumi.decodeString,
      ),
      defaultPrincipalModificationKind: pulumi.decodeOptionalInput(
        map['defaultPrincipalModificationKind'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharing: pulumi.decodeOptionalObjectInput(
        map['sharing'],
        AttachedDatabaseConfigurationSharing.fromMap,
      ),
    );
  }
}
