// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_throughput_pool_account_args_doc}
/// Arguments for getThroughputPoolAccount.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_throughput_pool_account_args_doc}
class const GetThroughputPoolAccountArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB global database account in a Throughput Pool
  required final pulumi.Input<String> throughputPoolAccountName,

  /// Cosmos DB Throughput Pool name.
  required final pulumi.Input<String> throughputPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'throughputPoolAccountName': throughputPoolAccountName,
      'throughputPoolName': throughputPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      throughputPoolAccountName: pulumi.decodeInput(
        map['throughputPoolAccountName'],
        pulumi.decodeString,
      ),
      throughputPoolName: pulumi.decodeInput(
        map['throughputPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
