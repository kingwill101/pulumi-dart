// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_throughput_pool_args_doc}
/// The set of arguments for ThroughputPool.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_throughput_pool_args_doc}
class const ThroughputPoolArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Value for throughput to be shared among CosmosDB resources in the pool.
  final pulumi.Input<int?>? maxThroughput,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Cosmos DB Throughput Pool name.
  final pulumi.Input<String?>? throughputPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'maxThroughput': ?maxThroughput,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'throughputPoolName': ?throughputPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxThroughput: pulumi.decodeOptionalInput(
        map['maxThroughput'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputPoolName: pulumi.decodeOptionalInput(
        map['throughputPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
