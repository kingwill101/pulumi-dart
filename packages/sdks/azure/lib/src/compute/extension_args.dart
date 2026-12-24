// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_protected_settings_from_key_vault.dart';

/// {@template pulumi_compute_extension_extension_args_doc}
/// The set of arguments for Extension.
/// {@endtemplate}
/// {@macro pulumi_compute_extension_extension_args_doc}
class const ExtensionArgs({
  /// Specifies if the platform deploys the latest minor version update to the `typeHandlerVersion` specified.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// Should the Extension be automatically updated whenever the Publisher releases a new version of this VM Extension?
  final pulumi.Input<bool?>? automaticUpgradeEnabled,

  /// Should failures from the extension be suppressed? Possible values are `true` or `false`. Defaults to `false`.
  ///
  /// &gt; **Note:** Operational failures such as not connecting to the VM will not be suppressed regardless of the `failureSuppressionEnabled` value.
  final pulumi.Input<bool?>? failureSuppressionEnabled,

  /// The name of the virtual machine extension peering. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The protectedSettings passed to the extension, like settings, these are specified as a JSON object in a string.
  ///
  /// &gt; **Note:** Certain VM Extensions require that the keys in the `protectedSettings` block are case sensitive. If you're seeing unhelpful errors, please ensure the keys are consistent with how Azure is expecting them (for instance, for the `JsonADDomainExtension` extension, the keys are expected to be in `TitleCase`.)
  final pulumi.Input<String?>? protectedSettings,

  /// A `protectedSettingsFromKeyVault` block as defined below.
  ///
  /// &gt; **Note:** `protectedSettingsFromKeyVault` cannot be used with `protectedSettings`
  final pulumi.Input<ExtensionProtectedSettingsFromKeyVault?>?
  protectedSettingsFromKeyVault,

  /// Specifies the collection of extension names after which this extension needs to be provisioned.
  final pulumi.Input<List<String>?>? provisionAfterExtensions,

  /// The publisher of the extension, available publishers can be found by using the Azure CLI. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisher,

  /// The settings passed to the extension, these are specified as a JSON object in a string.
  ///
  /// &gt; **Note:** Certain VM Extensions require that the keys in the `settings` block are case sensitive. If you're seeing unhelpful errors, please ensure the keys are consistent with how Azure is expecting them (for instance, for the `JsonADDomainExtension` extension, the keys are expected to be in `TitleCase`.)
  final pulumi.Input<String?>? settings,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of extension, available types for a publisher can be found using the Azure CLI.
  ///
  /// &gt; **Note:** The `Publisher` and `Type` of Virtual Machine Extensions can be found using the Azure CLI, via:
  ///
  /// ```shell
  /// az vm extension image list --location westus -o table
  /// ```
  required final pulumi.Input<String> type,

  /// Specifies the version of the extension to use, available versions can be found using the Azure CLI.
  required final pulumi.Input<String> typeHandlerVersion,

  /// The ID of the Virtual Machine. Changing this forces a new resource to be created
  required final pulumi.Input<String> virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'automaticUpgradeEnabled': ?automaticUpgradeEnabled,
      'failureSuppressionEnabled': ?failureSuppressionEnabled,
      'name': ?name,
      'protectedSettings': ?protectedSettings,
      'protectedSettingsFromKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            ExtensionProtectedSettingsFromKeyVault,
            Map<String, dynamic>
          >(protectedSettingsFromKeyVault, (value) => value.toMap()),
      'provisionAfterExtensions': ?provisionAfterExtensions,
      'publisher': publisher,
      'settings': ?settings,
      'tags': ?tags,
      'type': type,
      'typeHandlerVersion': typeHandlerVersion,
      'virtualMachineId': virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeMinorVersion: pulumi.decodeOptionalInput(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      automaticUpgradeEnabled: pulumi.decodeOptionalInput(
        map['automaticUpgradeEnabled'],
        pulumi.decodeBool,
      ),
      failureSuppressionEnabled: pulumi.decodeOptionalInput(
        map['failureSuppressionEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        pulumi.decodeString,
      ),
      protectedSettingsFromKeyVault: pulumi.decodeOptionalObjectInput(
        map['protectedSettingsFromKeyVault'],
        ExtensionProtectedSettingsFromKeyVault.fromMap,
      ),
      provisionAfterExtensions: pulumi.decodeOptionalInput(
        map['provisionAfterExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
