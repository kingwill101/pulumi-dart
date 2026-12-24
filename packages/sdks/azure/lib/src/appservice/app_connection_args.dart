// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_connection_authentication.dart';
import 'app_connection_secret_store.dart';

/// {@template pulumi_appservice_app_connection_app_connection_args_doc}
/// The set of arguments for AppConnection.
/// {@endtemplate}
/// {@macro pulumi_appservice_app_connection_app_connection_args_doc}
class const AppConnectionArgs({
  /// The authentication info. An `authentication` block as defined below.
  ///
  /// &gt; **Note:** If a Managed Identity is used, this will need to be configured on the App Service.
  required final pulumi.Input<AppConnectionAuthentication> authentication,
  final pulumi.Input<String?>? clientType,

  /// The ID of the data source function app. Changing this forces a new resource to be created.
  required final pulumi.Input<String> functionAppId,

  /// The name of the service connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<AppConnectionSecretStore?>? secretStore,

  /// The ID of the target resource. Changing this forces a new resource to be created. Possible target resources are `Postgres`, `PostgresFlexible`, `Mysql`, `Sql`, `Redis`, `RedisEnterprise`, `CosmosCassandra`, `CosmosGremlin`, `CosmosMongo`, `CosmosSql`, `CosmosTable`, `StorageBlob`, `StorageQueue`, `StorageFile`, `StorageTable`, `AppConfig`, `EventHub`, `ServiceBus`, `SignalR`, `WebPubSub`, `ConfluentKafka`. The integration guide can be found [here](https://learn.microsoft.com/en-us/azure/service-connector/how-to-integrate-postgres).
  required final pulumi.Input<String> targetResourceId,
  final pulumi.Input<String?>? vnetSolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            AppConnectionAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'clientType': ?clientType,
      'functionAppId': functionAppId,
      'name': ?name,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            AppConnectionSecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'targetResourceId': targetResourceId,
      'vnetSolution': ?vnetSolution,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        AppConnectionAuthentication.fromMap,
      ),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        pulumi.decodeString,
      ),
      functionAppId: pulumi.decodeInput(
        map['functionAppId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        AppConnectionSecretStore.fromMap,
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      vnetSolution: pulumi.decodeOptionalInput(
        map['vnetSolution'],
        pulumi.decodeString,
      ),
    );
  }
}
