// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_scale_set_extension_protected_settings_from_key_vault.dart';

/// {@template pulumi_compute_virtual_machine_scale_set_extension_virtual_machine_scale_set_extension_args_doc}
/// The set of arguments for VirtualMachineScaleSetExtension.
/// {@endtemplate}
/// {@macro pulumi_compute_virtual_machine_scale_set_extension_virtual_machine_scale_set_extension_args_doc}
class const VirtualMachineScaleSetExtensionArgs({
  /// Should the latest version of the Extension be used at Deployment Time, if one is available? This won't auto-update the extension on existing installation. Defaults to `true`.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// Should the Extension be automatically updated whenever the Publisher releases a new version of this VM Extension?
  final pulumi.Input<bool?>? automaticUpgradeEnabled,

  /// Should failures from the extension be suppressed? Possible values are `true` or `false`. Defaults to `false`.
  ///
  /// &gt; **Note:** Operational failures such as not connecting to the VM will not be suppressed regardless of the `failureSuppressionEnabled` value.
  final pulumi.Input<bool?>? failureSuppressionEnabled,

  /// A value which, when different to the previous value can be used to force-run the Extension even if the Extension Configuration hasn't changed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// The name for the Virtual Machine Scale Set Extension. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A JSON String which specifies Sensitive Settings (such as Passwords) for the Extension.
  ///
  /// &gt; **Note:** Keys within the `protectedSettings` block are notoriously case-sensitive, where the casing required (e.g. TitleCase vs snakeCase) depends on the Extension being used. Please refer to the documentation for the specific Virtual Machine Extension you're looking to use for more information.
  final pulumi.Input<String?>? protectedSettings,

  /// A `protectedSettingsFromKeyVault` block as defined below.
  ///
  /// &gt; **Note:** `protectedSettingsFromKeyVault` cannot be used with `protectedSettings`
  final pulumi.Input<
    VirtualMachineScaleSetExtensionProtectedSettingsFromKeyVault?
  >?
  protectedSettingsFromKeyVault,

  /// An ordered list of Extension names which this should be provisioned after.
  final pulumi.Input<List<String>?>? provisionAfterExtensions,

  /// Specifies the Publisher of the Extension. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisher,

  /// A JSON String which specifies Settings for the Extension.
  ///
  /// &gt; **Note:** Keys within the `settings` block are notoriously case-sensitive, where the casing required (e.g. TitleCase vs snakeCase) depends on the Extension being used. Please refer to the documentation for the specific Virtual Machine Extension you're looking to use for more information.
  final pulumi.Input<String?>? settings,

  /// Specifies the Type of the Extension. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,

  /// Specifies the version of the extension to use, available versions can be found using the Azure CLI.
  ///
  /// &gt; **Note:** The `Publisher` and `Type` of Virtual Machine Scale Set Extensions can be found using the Azure CLI, via:
  ///
  /// ```shell
  /// az vmss extension image list --location westus -o table
  /// ```
  required final pulumi.Input<String> typeHandlerVersion,

  /// The ID of the Virtual Machine Scale Set. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This should be the ID from the `azure.compute.LinuxVirtualMachineScaleSet` or `azure.compute.WindowsVirtualMachineScaleSet` resource - when using the older `azure.compute.ScaleSet` resource extensions should instead be defined inline.
  required final pulumi.Input<String> virtualMachineScaleSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'automaticUpgradeEnabled': ?automaticUpgradeEnabled,
      'failureSuppressionEnabled': ?failureSuppressionEnabled,
      'forceUpdateTag': ?forceUpdateTag,
      'name': ?name,
      'protectedSettings': ?protectedSettings,
      'protectedSettingsFromKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetExtensionProtectedSettingsFromKeyVault,
            Map<String, dynamic>
          >(protectedSettingsFromKeyVault, (value) => value.toMap()),
      'provisionAfterExtensions': ?provisionAfterExtensions,
      'publisher': publisher,
      'settings': ?settings,
      'type': type,
      'typeHandlerVersion': typeHandlerVersion,
      'virtualMachineScaleSetId': virtualMachineScaleSetId,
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
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        pulumi.decodeString,
      ),
      protectedSettingsFromKeyVault: pulumi.decodeOptionalObjectInput(
        map['protectedSettingsFromKeyVault'],
        VirtualMachineScaleSetExtensionProtectedSettingsFromKeyVault.fromMap,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
      virtualMachineScaleSetId: pulumi.decodeInput(
        map['virtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
