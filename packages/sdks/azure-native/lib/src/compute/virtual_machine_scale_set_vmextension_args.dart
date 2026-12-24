// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_reference.dart';
import 'virtual_machine_extension_instance_view.dart';

/// {@template pulumi_compute_virtual_machine_scale_set_vmextension_args_doc}
/// The set of arguments for VirtualMachineScaleSetVMExtension.
/// {@endtemplate}
/// {@macro pulumi_compute_virtual_machine_scale_set_vmextension_args_doc}
class const VirtualMachineScaleSetVMExtensionArgs({
  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// Indicates whether the extension should be automatically upgraded by the platform if there is a newer version of the extension available.
  final pulumi.Input<bool?>? enableAutomaticUpgrade,

  /// How the extension handler should be forced to update even if the extension configuration has not changed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// The instance ID of the virtual machine.
  required final pulumi.Input<String> instanceId,

  /// The virtual machine extension instance view.
  final pulumi.Input<VirtualMachineExtensionInstanceView?>? instanceView,

  /// The location of the extension.
  final pulumi.Input<String?>? location,

  /// The extension can contain either protectedSettings or protectedSettingsFromKeyVault or no protected settings at all.
  final pulumi.Input<dynamic>? protectedSettings,

  /// The extensions protected settings that are passed by reference, and consumed from key vault
  final pulumi.Input<KeyVaultSecretReference?>? protectedSettingsFromKeyVault,

  /// Collection of extension names after which this extension needs to be provisioned.
  final pulumi.Input<List<String>?>? provisionAfterExtensions,

  /// The name of the extension handler publisher.
  final pulumi.Input<String?>? publisher,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Json formatted public settings for the extension.
  final pulumi.Input<dynamic>? settings,

  /// Indicates whether failures stemming from the extension will be suppressed (Operational failures such as not connecting to the VM will not be suppressed regardless of this value). The default is false.
  final pulumi.Input<bool?>? suppressFailures,

  /// Specifies the type of the extension; an example is "CustomScriptExtension".
  final pulumi.Input<String?>? type,

  /// Specifies the version of the script handler.
  final pulumi.Input<String?>? typeHandlerVersion,

  /// The name of the virtual machine extension.
  final pulumi.Input<String?>? vmExtensionName,

  /// The name of the VM scale set.
  required final pulumi.Input<String> vmScaleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'forceUpdateTag': ?forceUpdateTag,
      'instanceId': instanceId,
      'instanceView':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineExtensionInstanceView,
            Map<String, dynamic>
          >(instanceView, (value) => value.toMap()),
      'location': ?location,
      'protectedSettings': ?protectedSettings,
      'protectedSettingsFromKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretReference,
            Map<String, dynamic>
          >(protectedSettingsFromKeyVault, (value) => value.toMap()),
      'provisionAfterExtensions': ?provisionAfterExtensions,
      'publisher': ?publisher,
      'resourceGroupName': resourceGroupName,
      'settings': ?settings,
      'suppressFailures': ?suppressFailures,
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
      'vmExtensionName': ?vmExtensionName,
      'vmScaleSetName': vmScaleSetName,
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
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      instanceView: pulumi.decodeOptionalObjectInput(
        map['instanceView'],
        VirtualMachineExtensionInstanceView.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        (value) => value,
      ),
      protectedSettingsFromKeyVault: pulumi.decodeOptionalObjectInput(
        map['protectedSettingsFromKeyVault'],
        KeyVaultSecretReference.fromMap,
      ),
      provisionAfterExtensions: pulumi.decodeOptionalInput(
        map['provisionAfterExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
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
      vmExtensionName: pulumi.decodeOptionalInput(
        map['vmExtensionName'],
        pulumi.decodeString,
      ),
      vmScaleSetName: pulumi.decodeInput(
        map['vmScaleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
