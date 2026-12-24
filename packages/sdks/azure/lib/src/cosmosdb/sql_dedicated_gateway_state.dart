// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SqlDedicatedGateway resources.
class const SqlDedicatedGatewayState({
  /// The resource ID of the CosmosDB Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? cosmosdbAccountId,

  /// The instance count for the CosmosDB SQL Dedicated Gateway. Possible value is between `1` and `5`.
  final pulumi.Input<int?>? instanceCount,

  /// The instance size for the CosmosDB SQL Dedicated Gateway. Changing this forces a new resource to be created. Possible values are `Cosmos.D4s`, `Cosmos.D8s` and `Cosmos.D16s`.
  final pulumi.Input<String?>? instanceSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cosmosdbAccountId': ?cosmosdbAccountId,
      'instanceCount': ?instanceCount,
      'instanceSize': ?instanceSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosdbAccountId: pulumi.decodeOptionalInput(
        map['cosmosdbAccountId'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSize: pulumi.decodeOptionalInput(
        map['instanceSize'],
        pulumi.decodeString,
      ),
    );
  }
}
