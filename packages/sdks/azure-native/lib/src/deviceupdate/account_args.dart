// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption.dart';
import 'managed_service_identity.dart';
import 'private_endpoint_connection.dart';

/// {@template pulumi_deviceupdate_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_deviceupdate_account_args_doc}
class AccountArgs {
  /// Account name.
  final pulumi.Input<String?>? accountName;

  /// CMK encryption at rest properties
  final pulumi.Input<Encryption?>? encryption;

  /// The type of identity used for the resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// List of private endpoint connections associated with the account.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<PrivateEndpointConnection>?>?
  privateEndpointConnections;

  /// Whether or not public network access is allowed for the account.
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// The resource group name.
  final pulumi.Input<String> resourceGroupName;

  /// Device Update Sku
  final pulumi.Input<dynamic>? sku;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AccountArgs].
  /// [accountName] Account name.
  /// [encryption] CMK encryption at rest properties
  /// [identity] The type of identity used for the resource.
  /// [location] The geo-location where the resource lives
  /// [privateEndpointConnections] List of private endpoint connections associated with the account.
  /// [publicNetworkAccess] Whether or not public network access is allowed for the account.
  /// [resourceGroupName] The resource group name.
  /// [sku] Device Update Sku
  /// [tags] Resource tags.
  new({
    this.accountName,
    this.encryption,
    this.identity,
    this.location,
    this.privateEndpointConnections,
    pulumi.Input<dynamic>? publicNetworkAccess,
    required this.resourceGroupName,
    pulumi.Input<dynamic>? sku,
    this.tags,
  }) : publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled'),
       sku = sku ?? pulumi.Input.fromValue('Standard');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateEndpointConnection.fromMap),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
