// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_customer_managed_key.dart';
import 'server_identity.dart';

/// Input properties used for looking up and filtering Server resources.
class const ServerState({
  /// A `customerManagedKey` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ServerCustomerManagedKey?>? customerManagedKey,

  /// The Fluid tenantId for this server.
  final pulumi.Input<String?>? frsTenantId,

  /// An `identity` block as defined below.
  final pulumi.Input<ServerIdentity?>? identity,

  /// The Azure Region where the Fluid Relay Server should exist. Changing this forces a new Fluid Relay Server to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Fluid Relay Server. Changing this forces a new Fluid Relay Server to be created.
  final pulumi.Input<String?>? name,

  /// An array of the Fluid Relay Orderer endpoints. This will be deprecated in future version of fluid relay server and will always be empty, [more details](https://learn.microsoft.com/en-us/azure/azure-fluid-relay/concepts/version-compatibility).
  final pulumi.Input<List<String>?>? ordererEndpoints,

  /// The primary key for this server.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the Resource Group where the Fluid Relay Server should exist. Changing this forces a new Fluid Relay Server to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The secondary key for this server.
  final pulumi.Input<String?>? secondaryKey,

  /// An array of service endpoints for this Fluid Relay Server.
  final pulumi.Input<List<String>?>? serviceEndpoints,

  /// An array of storage endpoints for this Fluid Relay Server. This will be deprecated in future version of fluid relay server and will always be empty, [more details](https://learn.microsoft.com/en-us/azure/azure-fluid-relay/concepts/version-compatibility).
  final pulumi.Input<List<String>?>? storageEndpoints,

  /// Sku of the storage associated with the resource, Possible values are `standard` and `basic`. Changing this forces a new Fluid Relay Server to be created.
  final pulumi.Input<String?>? storageSku,

  /// A mapping of tags which should be assigned to the Fluid Relay Server.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKey':
          ?pulumi.Input.mapOptionalInputValue<
            ServerCustomerManagedKey,
            Map<String, dynamic>
          >(customerManagedKey, (value) => value.toMap()),
      'frsTenantId': ?frsTenantId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServerIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'ordererEndpoints': ?ordererEndpoints,
      'primaryKey': ?primaryKey,
      'resourceGroupName': ?resourceGroupName,
      'secondaryKey': ?secondaryKey,
      'serviceEndpoints': ?serviceEndpoints,
      'storageEndpoints': ?storageEndpoints,
      'storageSku': ?storageSku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKey: pulumi.decodeOptionalObjectInput(
        map['customerManagedKey'],
        ServerCustomerManagedKey.fromMap,
      ),
      frsTenantId: pulumi.decodeOptionalInput(
        map['frsTenantId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServerIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ordererEndpoints: pulumi.decodeOptionalInput(
        map['ordererEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      serviceEndpoints: pulumi.decodeOptionalInput(
        map['serviceEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageEndpoints: pulumi.decodeOptionalInput(
        map['storageEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageSku: pulumi.decodeOptionalInput(
        map['storageSku'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
