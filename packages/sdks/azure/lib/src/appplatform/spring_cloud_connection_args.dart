// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_connection_authentication.dart';
import 'spring_cloud_connection_secret_store.dart';

/// {@template pulumi_appplatform_spring_cloud_connection_spring_cloud_connection_args_doc}
/// The set of arguments for SpringCloudConnection.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_connection_spring_cloud_connection_args_doc}
class const SpringCloudConnectionArgs({
  /// The authentication info. An `authentication` block as defined below.
  required final pulumi.Input<SpringCloudConnectionAuthentication>
  authentication,
  final pulumi.Input<String?>? clientType,

  /// The name of the service connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
  final pulumi.Input<SpringCloudConnectionSecretStore?>? secretStore,

  /// The ID of the data source spring cloud. Changing this forces a new resource to be created.
  required final pulumi.Input<String> springCloudId,

  /// The ID of the target resource. Changing this forces a new resource to be created. Possible target resources are `Postgres`, `PostgresFlexible`, `Mysql`, `Sql`, `Redis`, `RedisEnterprise`, `CosmosCassandra`, `CosmosGremlin`, `CosmosMongo`, `CosmosSql`, `CosmosTable`, `StorageBlob`, `StorageQueue`, `StorageFile`, `StorageTable`, `AppConfig`, `EventHub`, `ServiceBus`, `SignalR`, `WebPubSub`, `ConfluentKafka`. The integration guide can be found [here](https://learn.microsoft.com/en-us/azure/service-connector/how-to-integrate-postgres).
  required final pulumi.Input<String> targetResourceId,
  final pulumi.Input<String?>? vnetSolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            SpringCloudConnectionAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'clientType': ?clientType,
      'name': ?name,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudConnectionSecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'springCloudId': springCloudId,
      'targetResourceId': targetResourceId,
      'vnetSolution': ?vnetSolution,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        SpringCloudConnectionAuthentication.fromMap,
      ),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        SpringCloudConnectionSecretStore.fromMap,
      ),
      springCloudId: pulumi.decodeInput(
        map['springCloudId'],
        pulumi.decodeString,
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
