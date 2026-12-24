// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_cors.dart';
import 'account_data_store.dart';
import 'account_identity.dart';

/// {@template pulumi_maps_account_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_maps_account_account_args_doc}
class const AccountArgs({
  /// A `cors` block as defined below
  final pulumi.Input<AccountCors?>? cors,

  /// One or more `dataStore` blocks as defined below.
  final pulumi.Input<List<AccountDataStore>?>? dataStores,

  /// An `identity` block as defined below.
  final pulumi.Input<AccountIdentity?>? identity,

  /// Is local authentication enabled for this Azure Maps Account? When `false`, all authentication to the Azure Maps data-plane REST API is disabled, except Azure AD authentication. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// The Location in which the Azure Maps Account should be provisioned. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Azure Maps Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which the Azure Maps Account should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the Azure Maps Account. Possible values are `S0`, `S1` and `G2`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Gen1 SKUs (`S0` and `S1`) are deprecated and can no longer be used for new deployments, which should instead use a Gen2 SKU (`G2`) - more information can be found [in the Azure documentation](https://learn.microsoft.com/azure/azure-maps/how-to-manage-pricing-tier).
  required final pulumi.Input<String> skuName,

  /// A mapping of tags to assign to the Azure Maps Account.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            AccountCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'dataStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountDataStore>,
            List<Map<String, dynamic>>
          >(
            dataStores,
            (value) =>
                pulumi.Input.encodeList<AccountDataStore, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'skuName': skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cors: pulumi.decodeOptionalObjectInput(map['cors'], AccountCors.fromMap),
      dataStores: pulumi.decodeOptionalInput(
        map['dataStores'],
        (value) => pulumi.decodeObjectList(value, AccountDataStore.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AccountIdentity.fromMap,
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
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
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
