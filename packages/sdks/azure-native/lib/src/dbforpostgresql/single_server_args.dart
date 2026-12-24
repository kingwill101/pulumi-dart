// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_identity.dart';
import 'single_server_sku.dart';

/// {@template pulumi_dbforpostgresql_single_server_args_doc}
/// The set of arguments for SingleServer.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_single_server_args_doc}
class const SingleServerArgs({
  /// The Azure Active Directory identity of the server.
  final pulumi.Input<ResourceIdentity?>? identity,

  /// The location the resource resides in.
  final pulumi.Input<String?>? location,

  /// Properties of the server.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  final pulumi.Input<String?>? serverName,

  /// The SKU (pricing tier) of the server.
  final pulumi.Input<SingleServerSku?>? sku,

  /// Application-specific metadata in the form of key-value pairs.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'serverName': ?serverName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SingleServerSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        SingleServerSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
