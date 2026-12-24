// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_read_only_following_database_args_doc}
/// The set of arguments for ReadOnlyFollowingDatabase.
/// {@endtemplate}
/// {@macro pulumi_synapse_read_only_following_database_args_doc}
class const ReadOnlyFollowingDatabaseArgs({
  /// The name of the database in the Kusto pool.
  final pulumi.Input<String?>? databaseName,

  /// The time the data should be kept in cache for fast queries in TimeSpan.
  final pulumi.Input<String?>? hotCachePeriod,

  /// Kind of the database
  /// Expected value is 'ReadOnlyFollowing'.
  required final pulumi.Input<String> kind,

  /// The name of the Kusto pool.
  required final pulumi.Input<String> kustoPoolName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'hotCachePeriod': ?hotCachePeriod,
      'kind': kind,
      'kustoPoolName': kustoPoolName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      hotCachePeriod: pulumi.decodeOptionalInput(
        map['hotCachePeriod'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      kustoPoolName: pulumi.decodeInput(
        map['kustoPoolName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
