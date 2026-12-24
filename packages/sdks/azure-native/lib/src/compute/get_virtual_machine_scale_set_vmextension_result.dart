// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_reference_response.dart';
import 'virtual_machine_extension_instance_view_response.dart';

/// Result data returned by getVirtualMachineScaleSetVMExtension.
class const GetVirtualMachineScaleSetVMExtensionResult({
  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true.
  final bool? autoUpgradeMinorVersion,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Indicates whether the extension should be automatically upgraded by the platform if there is a newer version of the extension available.
  final bool? enableAutomaticUpgrade,

  /// How the extension handler should be forced to update even if the extension configuration has not changed.
  final String? forceUpdateTag,

  /// Resource Id
  final String? id,

  /// The virtual machine extension instance view.
  final VirtualMachineExtensionInstanceViewResponse? instanceView,

  /// The location of the extension.
  final String? location,

  /// Resource name
  final String? name,

  /// The extension can contain either protectedSettings or protectedSettingsFromKeyVault or no protected settings at all.
  final dynamic protectedSettings,

  /// The extensions protected settings that are passed by reference, and consumed from key vault
  final KeyVaultSecretReferenceResponse? protectedSettingsFromKeyVault,

  /// Collection of extension names after which this extension needs to be provisioned.
  final List<String>? provisionAfterExtensions,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The name of the extension handler publisher.
  final String? publisher,

  /// Json formatted public settings for the extension.
  final dynamic settings,

  /// Indicates whether failures stemming from the extension will be suppressed (Operational failures such as not connecting to the VM will not be suppressed regardless of this value). The default is false.
  final bool? suppressFailures,

  /// Resource type
  final String? type,

  /// Specifies the version of the script handler.
  final String? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'azureApiVersion': ?azureApiVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'location': ?location,
      'name': ?name,
      'protectedSettings': ?protectedSettings,
      'protectedSettingsFromKeyVault': ?protectedSettingsFromKeyVault?.toMap(),
      'provisionAfterExtensions': ?provisionAfterExtensions,
      'provisioningState': ?provisioningState,
      'publisher': ?publisher,
      'settings': ?settings,
      'suppressFailures': ?suppressFailures,
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeMinorVersion: pulumi.decodeOptional(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enableAutomaticUpgrade: pulumi.decodeOptional(
        map['enableAutomaticUpgrade'],
        pulumi.decodeBool,
      ),
      forceUpdateTag: pulumi.decodeOptional(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        VirtualMachineExtensionInstanceViewResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptional(
        map['protectedSettings'],
        (value) => value,
      ),
      protectedSettingsFromKeyVault: pulumi.decodeNullableObject(
        map['protectedSettingsFromKeyVault'],
        KeyVaultSecretReferenceResponse.fromMap,
      ),
      provisionAfterExtensions: pulumi.decodeOptional(
        map['provisionAfterExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptional(map['publisher'], pulumi.decodeString),
      settings: pulumi.decodeOptional(map['settings'], (value) => value),
      suppressFailures: pulumi.decodeOptional(
        map['suppressFailures'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptional(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
