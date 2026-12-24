// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_extension_args_doc}
/// The set of arguments for Extension.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_extension_args_doc}
class const ExtensionArgs({
  /// The name of the proxy resource holding details of HCI ArcSetting information.
  required final pulumi.Input<String> arcSettingName,

  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// Indicates whether the extension should be automatically upgraded by the platform if there is a newer version available.
  final pulumi.Input<bool?>? enableAutomaticUpgrade,

  /// The name of the machine extension.
  final pulumi.Input<String?>? extensionName,

  /// How the extension handler should be forced to update even if the extension configuration has not changed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// Protected settings (may contain secrets).
  final pulumi.Input<dynamic>? protectedSettings,

  /// The name of the extension handler publisher.
  final pulumi.Input<String?>? publisher,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Json formatted public settings for the extension.
  final pulumi.Input<dynamic>? settings,

  /// Specifies the type of the extension; an example is "CustomScriptExtension".
  final pulumi.Input<String?>? type,

  /// Specifies the version of the script handler. Latest version would be used if not specified.
  final pulumi.Input<String?>? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcSettingName': arcSettingName,
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'clusterName': clusterName,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'extensionName': ?extensionName,
      'forceUpdateTag': ?forceUpdateTag,
      'protectedSettings': ?protectedSettings,
      'publisher': ?publisher,
      'resourceGroupName': resourceGroupName,
      'settings': ?settings,
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcSettingName: pulumi.decodeInput(
        map['arcSettingName'],
        pulumi.decodeString,
      ),
      autoUpgradeMinorVersion: pulumi.decodeOptionalInput(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptionalInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
