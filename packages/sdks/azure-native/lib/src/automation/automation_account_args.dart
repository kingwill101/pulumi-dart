// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_properties.dart';
import 'identity.dart';
import 'sku.dart';

/// {@template pulumi_automation_automation_account_args_doc}
/// The set of arguments for AutomationAccount.
/// {@endtemplate}
/// {@macro pulumi_automation_automation_account_args_doc}
class const AutomationAccountArgs({
  /// The name of the automation account.
  final pulumi.Input<String?>? automationAccountName,

  /// Indicates whether requests using non-AAD authentication are blocked
  final pulumi.Input<bool?>? disableLocalAuth,

  /// Set the encryption properties for the automation account
  final pulumi.Input<EncryptionProperties?>? encryption,

  /// Sets the identity property for automation account
  final pulumi.Input<Identity?>? identity,

  /// Gets or sets the location of the resource.
  final pulumi.Input<String?>? location,

  /// Gets or sets name of the resource.
  final pulumi.Input<String?>? name,

  /// Indicates whether traffic on the non-ARM endpoint (Webhook/Agent) is allowed from the public internet
  final pulumi.Input<bool?>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets account SKU.
  final pulumi.Input<Sku?>? sku,

  /// Gets or sets the tags attached to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': ?automationAccountName,
      'disableLocalAuth': ?disableLocalAuth,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionProperties,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'name': ?name,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeOptionalInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionProperties.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
