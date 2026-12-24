// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_customer_managed_key.dart';
import 'server_identity.dart';

/// {@template pulumi_fluidrelay_server_server_args_doc}
/// The set of arguments for Server.
/// {@endtemplate}
/// {@macro pulumi_fluidrelay_server_server_args_doc}
class const ServerArgs({
  /// A `customerManagedKey` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ServerCustomerManagedKey?>? customerManagedKey,

  /// An `identity` block as defined below.
  final pulumi.Input<ServerIdentity?>? identity,

  /// The Azure Region where the Fluid Relay Server should exist. Changing this forces a new Fluid Relay Server to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Fluid Relay Server. Changing this forces a new Fluid Relay Server to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Fluid Relay Server should exist. Changing this forces a new Fluid Relay Server to be created.
  required final pulumi.Input<String> resourceGroupName,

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
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServerIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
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
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServerIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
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
