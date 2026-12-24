// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_throughput_pool_args_doc}
/// Arguments for getThroughputPool.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_throughput_pool_args_doc}
class const GetThroughputPoolArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB Throughput Pool name.
  required final pulumi.Input<String> throughputPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'throughputPoolName': throughputPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      throughputPoolName: pulumi.decodeInput(
        map['throughputPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
