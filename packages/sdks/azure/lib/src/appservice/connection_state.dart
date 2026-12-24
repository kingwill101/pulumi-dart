// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_authentication.dart';
import 'connection_secret_store.dart';

/// Input properties used for looking up and filtering Connection resources.
class const ConnectionState({
  /// The ID of the data source web app. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appServiceId,

  /// The authentication info. An `authentication` block as defined below.
  ///
  /// &gt; **Note:** If a Managed Identity is used, this will need to be configured on the App Service.
  final pulumi.Input<ConnectionAuthentication?>? authentication,
  final pulumi.Input<String?>? clientType,

  /// The name of the service connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<ConnectionSecretStore?>? secretStore,

  /// The ID of the target resource. Changing this forces a new resource to be created. Possible target resources are `Postgres`, `PostgresFlexible`, `Mysql`, `Sql`, `Redis`, `RedisEnterprise`, `CosmosCassandra`, `CosmosGremlin`, `CosmosMongo`, `CosmosSql`, `CosmosTable`, `StorageBlob`, `StorageQueue`, `StorageFile`, `StorageTable`, `AppConfig`, `EventHub`, `ServiceBus`, `SignalR`, `WebPubSub`, `ConfluentKafka`. The integration guide can be found [here](https://learn.microsoft.com/en-us/azure/service-connector/how-to-integrate-postgres).
  final pulumi.Input<String?>? targetResourceId,
  final pulumi.Input<String?>? vnetSolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceId': ?appServiceId,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'clientType': ?clientType,
      'name': ?name,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'targetResourceId': ?targetResourceId,
      'vnetSolution': ?vnetSolution,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceId: pulumi.decodeOptionalInput(
        map['appServiceId'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        ConnectionAuthentication.fromMap,
      ),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        ConnectionSecretStore.fromMap,
      ),
      targetResourceId: pulumi.decodeOptionalInput(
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
