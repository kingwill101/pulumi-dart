// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_throughput_pool_account_args_doc}
/// The set of arguments for ThroughputPoolAccount.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_throughput_pool_account_args_doc}
class const ThroughputPoolAccountArgs({
  /// The location of  global database account in the throughputPool.
  final pulumi.Input<String?>? accountLocation,

  /// The resource identifier of global database account in the throughputPool.
  final pulumi.Input<String?>? accountResourceIdentifier,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Cosmos DB global database account in a Throughput Pool
  final pulumi.Input<String?>? throughputPoolAccountName,

  /// Cosmos DB Throughput Pool name.
  required final pulumi.Input<String> throughputPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountLocation': ?accountLocation,
      'accountResourceIdentifier': ?accountResourceIdentifier,
      'resourceGroupName': resourceGroupName,
      'throughputPoolAccountName': ?throughputPoolAccountName,
      'throughputPoolName': throughputPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountLocation: pulumi.decodeOptionalInput(
        map['accountLocation'],
        pulumi.decodeString,
      ),
      accountResourceIdentifier: pulumi.decodeOptionalInput(
        map['accountResourceIdentifier'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      throughputPoolAccountName: pulumi.decodeOptionalInput(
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
