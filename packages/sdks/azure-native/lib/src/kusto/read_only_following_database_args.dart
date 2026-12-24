// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_read_only_following_database_args_doc}
/// The set of arguments for ReadOnlyFollowingDatabase.
/// {@endtemplate}
/// {@macro pulumi_kusto_read_only_following_database_args_doc}
class const ReadOnlyFollowingDatabaseArgs({
  /// By default, any user who run operation on a database become an Admin on it. This property allows the caller to exclude the caller from Admins list.
  final pulumi.Input<String?>? callerRole,

  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the database in the Kusto cluster.
  final pulumi.Input<String?>? databaseName,

  /// The time the data should be kept in cache for fast queries in TimeSpan.
  final pulumi.Input<String?>? hotCachePeriod,

  /// Kind of the database
  /// Expected value is 'ReadOnlyFollowing'.
  required final pulumi.Input<String> kind,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callerRole': ?callerRole,
      'clusterName': clusterName,
      'databaseName': ?databaseName,
      'hotCachePeriod': ?hotCachePeriod,
      'kind': kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callerRole: pulumi.decodeOptionalInput(
        map['callerRole'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      hotCachePeriod: pulumi.decodeOptionalInput(
        map['hotCachePeriod'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
