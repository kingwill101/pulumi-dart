// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_endpoint_cosmosdb_account_endpoint_cosmosdb_account_args_doc}
/// The set of arguments for EndpointCosmosdbAccount.
/// {@endtemplate}
/// {@macro pulumi_iot_endpoint_cosmosdb_account_endpoint_cosmosdb_account_args_doc}
class const EndpointCosmosdbAccountArgs({
  /// The type used to authenticate against the Cosmos DB Account endpoint. Possible values are `keyBased` and `identityBased`. Defaults to `keyBased`.
  final pulumi.Input<String?>? authenticationType,

  /// The name of the Cosmos DB Container in the Cosmos DB Database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerName,

  /// The name of the Cosmos DB Database in the Cosmos DB Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseName,

  /// The URI of the Cosmos DB Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> endpointUri,

  /// The ID of the User Managed Identity used to authenticate against the Cosmos DB Account endpoint.
  ///
  /// &gt; **Note:** `identityId` can only be specified when `authenticationType` is `identityBased`. It must be one of the `identityIds` of the Iot Hub. If not specified when `authenticationType` is `identityBased`, System Assigned Managed Identity of the Iot Hub will be used.
  final pulumi.Input<String?>? identityId,

  /// The ID of the IoT Hub to create the endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubId,

  /// The name of the endpoint. The name must be unique across endpoint types. The following names are reserved: `events`, `operationsMonitoringEvents`, `fileNotifications` and `$default`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the partition key associated with the Cosmos DB Container.
  final pulumi.Input<String?>? partitionKeyName,

  /// The template for generating a synthetic partition key value for use within the Cosmos DB Container.
  final pulumi.Input<String?>? partitionKeyTemplate,

  /// The primary key of the Cosmos DB Account.
  ///
  /// &gt; **Note:** `primaryKey` must and can only be specified when `authenticationType` is `keyBased`.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group under which the Cosmos DB Account has been created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The secondary key of the Cosmos DB Account.
  ///
  /// &gt; **Note:** `secondaryKey` must and can only be specified when `authenticationType` is `keyBased`.
  final pulumi.Input<String?>? secondaryKey,

  /// The subscription ID for the endpoint.
  ///
  /// &gt; **Note:** When `subscriptionId` isn't specified it will be set to the subscription ID of the IoT Hub resource.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'containerName': containerName,
      'databaseName': databaseName,
      'endpointUri': endpointUri,
      'identityId': ?identityId,
      'iothubId': iothubId,
      'name': ?name,
      'partitionKeyName': ?partitionKeyName,
      'partitionKeyTemplate': ?partitionKeyTemplate,
      'primaryKey': ?primaryKey,
      'resourceGroupName': resourceGroupName,
      'secondaryKey': ?secondaryKey,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      identityId: pulumi.decodeOptionalInput(
        map['identityId'],
        pulumi.decodeString,
      ),
      iothubId: pulumi.decodeInput(map['iothubId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionKeyName: pulumi.decodeOptionalInput(
        map['partitionKeyName'],
        pulumi.decodeString,
      ),
      partitionKeyTemplate: pulumi.decodeOptionalInput(
        map['partitionKeyTemplate'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
