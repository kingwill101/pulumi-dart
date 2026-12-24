// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_response.dart';

/// The properties related to a cosmos DB sql container endpoint.
class const RoutingCosmosDBSqlApiPropertiesResponse({
  /// Method used to authenticate against the cosmos DB sql container endpoint
  final pulumi.Input<String?>? authenticationType,

  /// The name of the cosmos DB sql container in the cosmos DB database.
  required final pulumi.Input<String> containerName,

  /// The name of the cosmos DB database in the cosmos DB account.
  required final pulumi.Input<String> databaseName,

  /// The url of the cosmos DB account. It must include the protocol https://
  required final pulumi.Input<String> endpointUri,

  /// Id of the cosmos DB sql container endpoint
  required final pulumi.Input<String> id,

  /// Managed identity properties of routing cosmos DB container endpoint.
  final pulumi.Input<ManagedIdentityResponse?>? identity,

  /// The name that identifies this endpoint. The name can only include alphanumeric characters, periods, underscores, hyphens and has a maximum length of 64 characters. The following names are reserved:  events, fileNotifications, $default. Endpoint names must be unique across endpoint types.
  required final pulumi.Input<String> name,

  /// The name of the partition key associated with this cosmos DB sql container if one exists. This is an optional parameter.
  final pulumi.Input<String?>? partitionKeyName,

  /// The template for generating a synthetic partition key value for use with this cosmos DB sql container. The template must include at least one of the following placeholders: {iothub}, {deviceid}, {DD}, {MM}, and {YYYY}. Any one placeholder may be specified at most once, but order and non-placeholder components are arbitrary. This parameter is only required if PartitionKeyName is specified.
  final pulumi.Input<String?>? partitionKeyTemplate,

  /// The primary key of the cosmos DB account.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group of the cosmos DB account.
  final pulumi.Input<String?>? resourceGroup,

  /// The secondary key of the cosmos DB account.
  final pulumi.Input<String?>? secondaryKey,

  /// The subscription identifier of the cosmos DB account.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'containerName': containerName,
      'databaseName': databaseName,
      'endpointUri': endpointUri,
      'id': id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': name,
      'partitionKeyName': ?partitionKeyName,
      'partitionKeyTemplate': ?partitionKeyTemplate,
      'primaryKey': ?primaryKey,
      'resourceGroup': ?resourceGroup,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedIdentityResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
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
