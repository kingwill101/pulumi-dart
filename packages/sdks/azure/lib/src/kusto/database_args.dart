// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_database_database_args_doc}
/// The set of arguments for Database.
/// {@endtemplate}
/// {@macro pulumi_kusto_database_database_args_doc}
class const DatabaseArgs({
  /// Specifies the name of the Kusto Cluster this database will be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterName,

  /// The time the data that should be kept in cache for fast queries as ISO 8601 timespan. Default is unlimited. For more information see: [ISO 8601 Timespan](https://en.wikipedia.org/wiki/ISO_8601#Durations)
  final pulumi.Input<String?>? hotCachePeriod,

  /// The location where the Kusto Database should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Kusto Database to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Resource Group where the Kusto Database should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The time the data should be kept before it stops being accessible to queries as ISO 8601 timespan. Default is unlimited. For more information see: [ISO 8601 Timespan](https://en.wikipedia.org/wiki/ISO_8601#Durations)
  final pulumi.Input<String?>? softDeletePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'hotCachePeriod': ?hotCachePeriod,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'softDeletePeriod': ?softDeletePeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      hotCachePeriod: pulumi.decodeOptionalInput(
        map['hotCachePeriod'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      softDeletePeriod: pulumi.decodeOptionalInput(
        map['softDeletePeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
