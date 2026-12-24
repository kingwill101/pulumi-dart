// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_encryption.dart';
import 'account_identity.dart';

/// {@template pulumi_automation_account_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_automation_account_account_args_doc}
class const AccountArgs({
  /// An `encryption` block as defined below.
  final pulumi.Input<List<AccountEncryption>?>? encryptions,

  /// An `identity` block as defined below.
  final pulumi.Input<AccountIdentity?>? identity,

  /// Whether requests using non-AAD authentication are blocked. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Automation Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether public network access is allowed for the automation account. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group in which the Automation Account is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the account. Possible values are `Basic` and `Free`.
  required final pulumi.Input<String> skuName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountEncryption>,
            List<Map<String, dynamic>>
          >(
            encryptions,
            (value) =>
                pulumi.Input.encodeList<
                  AccountEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'skuName': skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptions: pulumi.decodeOptionalInput(
        map['encryptions'],
        (value) => pulumi.decodeObjectList(value, AccountEncryption.fromMap),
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
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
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
