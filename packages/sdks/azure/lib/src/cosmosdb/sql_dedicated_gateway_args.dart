// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_sql_dedicated_gateway_sql_dedicated_gateway_args_doc}
/// The set of arguments for SqlDedicatedGateway.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_sql_dedicated_gateway_sql_dedicated_gateway_args_doc}
class const SqlDedicatedGatewayArgs({
  /// The resource ID of the CosmosDB Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cosmosdbAccountId,

  /// The instance count for the CosmosDB SQL Dedicated Gateway. Possible value is between `1` and `5`.
  required final pulumi.Input<int> instanceCount,

  /// The instance size for the CosmosDB SQL Dedicated Gateway. Changing this forces a new resource to be created. Possible values are `Cosmos.D4s`, `Cosmos.D8s` and `Cosmos.D16s`.
  required final pulumi.Input<String> instanceSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosdbAccountId': cosmosdbAccountId,
      'instanceCount': instanceCount,
      'instanceSize': instanceSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosdbAccountId: pulumi.decodeInput(
        map['cosmosdbAccountId'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      instanceSize: pulumi.decodeInput(
        map['instanceSize'],
        pulumi.decodeString,
      ),
    );
  }
}
