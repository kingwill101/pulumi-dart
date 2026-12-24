// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OutputCosmosdb resources.
class const OutputCosmosdbState({
  /// The authentication mode for the CosmosDB database. Possible values are `ConnectionString` and `Msi`. Defaults to `ConnectionString`.
  final pulumi.Input<String?>? authenticationMode,

  /// The name of the CosmosDB container.
  final pulumi.Input<String?>? containerName,

  /// The account key for the CosmosDB database.
  final pulumi.Input<String?>? cosmosdbAccountKey,

  /// The ID of the CosmosDB database.
  final pulumi.Input<String?>? cosmosdbSqlDatabaseId,

  /// The name of the field in output events used to specify the primary key which insert or update operations are based on.
  final pulumi.Input<String?>? documentId,

  /// The name of the Stream Analytics Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the field in output events used to specify the key for partitioning output across collections. If `containerName` contains `{partition}` token, this property is required to be specified.
  final pulumi.Input<String?>? partitionKey,

  /// The ID of the Stream Analytics Job. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? streamAnalyticsJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'containerName': ?containerName,
      'cosmosdbAccountKey': ?cosmosdbAccountKey,
      'cosmosdbSqlDatabaseId': ?cosmosdbSqlDatabaseId,
      'documentId': ?documentId,
      'name': ?name,
      'partitionKey': ?partitionKey,
      'streamAnalyticsJobId': ?streamAnalyticsJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      cosmosdbAccountKey: pulumi.decodeOptionalInput(
        map['cosmosdbAccountKey'],
        pulumi.decodeString,
      ),
      cosmosdbSqlDatabaseId: pulumi.decodeOptionalInput(
        map['cosmosdbSqlDatabaseId'],
        pulumi.decodeString,
      ),
      documentId: pulumi.decodeOptionalInput(
        map['documentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobId: pulumi.decodeOptionalInput(
        map['streamAnalyticsJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
