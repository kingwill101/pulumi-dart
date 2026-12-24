// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_machine_extension_args_doc}
/// The set of arguments for MachineExtension.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_machine_extension_args_doc}
class const MachineExtensionArgs({
  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// Indicates whether the extension should be automatically upgraded by the platform if there is a newer version available.
  final pulumi.Input<bool?>? enableAutomaticUpgrade,

  /// The name of the machine extension.
  final pulumi.Input<String?>? extensionName,

  /// How the extension handler should be forced to update even if the extension configuration has not changed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// The extension can contain either protectedSettings or protectedSettingsFromKeyVault or no protected settings at all.
  final pulumi.Input<dynamic>? protectedSettings,

  /// The name of the extension handler publisher.
  final pulumi.Input<String?>? publisher,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Json formatted public settings for the extension.
  final pulumi.Input<dynamic>? settings,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the type of the extension; an example is "CustomScriptExtension".
  final pulumi.Input<String?>? type,

  /// Specifies the version of the script handler.
  final pulumi.Input<String?>? typeHandlerVersion,

  /// The name of the machine where the extension should be created or updated.
  required final pulumi.Input<String> virtualMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'extensionName': ?extensionName,
      'forceUpdateTag': ?forceUpdateTag,
      'location': ?location,
      'protectedSettings': ?protectedSettings,
      'publisher': ?publisher,
      'resourceGroupName': resourceGroupName,
      'settings': ?settings,
      'tags': ?tags,
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
      'virtualMachineName': virtualMachineName,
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
      extensionName: pulumi.decodeOptionalInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        (value) => value,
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptionalInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
      virtualMachineName: pulumi.decodeInput(
        map['virtualMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
