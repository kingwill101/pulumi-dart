// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_reference_response.dart';

/// Describes the properties of a Virtual Machine Scale Set Extension.
class const VirtualMachineScaleSetExtensionPropertiesResponse({
  /// Indicates whether the extension should use a newer minor version if one is
  /// available at deployment time. Once deployed, however, the extension will not
  /// upgrade minor versions unless redeployed, even with this property set to true.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// Indicates whether the extension should be automatically upgraded by the
  /// platform if there is a newer version of the extension available.
  final pulumi.Input<bool?>? enableAutomaticUpgrade,

  /// If a value is provided and is different from the previous value, the extension
  /// handler will be forced to update even if the extension configuration has not
  /// changed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// The extensions protected settings that are passed by reference, and consumed
  /// from key vault
  final pulumi.Input<KeyVaultSecretReferenceResponse?>?
  protectedSettingsFromKeyVault,

  /// Collection of extension names after which this extension needs to be
  /// provisioned.
  final pulumi.Input<List<String>?>? provisionAfterExtensions,

  /// The provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// The name of the extension handler publisher.
  final pulumi.Input<String?>? publisher,

  /// Json formatted public settings for the extension.
  final pulumi.Input<dynamic>? settings,

  /// Indicates whether failures stemming from the extension will be suppressed
  /// (Operational failures such as not connecting to the VM will not be suppressed
  /// regardless of this value). The default is false.
  final pulumi.Input<bool?>? suppressFailures,

  /// Specifies the type of the extension; an example is "CustomScriptExtension".
  final pulumi.Input<String?>? type,

  /// Specifies the version of the script handler.
  final pulumi.Input<String?>? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'forceUpdateTag': ?forceUpdateTag,
      'protectedSettingsFromKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(protectedSettingsFromKeyVault, (value) => value.toMap()),
      'provisionAfterExtensions': ?provisionAfterExtensions,
      'provisioningState': provisioningState,
      'publisher': ?publisher,
      'settings': ?settings,
      'suppressFailures': ?suppressFailures,
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeMinorVersion: pulumi.decodeOptionalInput(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      enableAutomaticUpgrade: pulumi.decodeOptionalInput(
        map['enableAutomaticUpgrade'],
        pulumi.decodeBool,
      ),
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      protectedSettingsFromKeyVault: pulumi.decodeOptionalObjectInput(
        map['protectedSettingsFromKeyVault'],
        KeyVaultSecretReferenceResponse.fromMap,
      ),
      provisionAfterExtensions: pulumi.decodeOptionalInput(
        map['provisionAfterExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalInput(map['settings'], (value) => value),
      suppressFailures: pulumi.decodeOptionalInput(
        map['suppressFailures'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptionalInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
