// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_stack_hci_extension_hci_extension_args_doc}
/// The set of arguments for HciExtension.
/// {@endtemplate}
/// {@macro pulumi_stack_hci_extension_hci_extension_args_doc}
class const HciExtensionArgs({
  /// The ID of the Azure Stack HCI Cluster Arc Setting. Changing this forces a new resource to be created.
  required final pulumi.Input<String> arcSettingId,

  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true. Changing this forces a new resource to be created. Possible values are `true` and `false`. Defaults to `true`.
  final pulumi.Input<bool?>? autoUpgradeMinorVersionEnabled,

  /// Indicates whether the extension should be automatically upgraded by the platform if there is a newer version available. Possible values are `true` and `false`. Defaults to `true`.
  final pulumi.Input<bool?>? automaticUpgradeEnabled,

  /// The name which should be used for this Azure Stack HCI Extension. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The json formatted protected settings for the extension.
  final pulumi.Input<String?>? protectedSettings,

  /// The name of the extension handler publisher, such as `Microsoft.Azure.Monitor`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> publisher,

  /// The json formatted public settings for the extension.
  final pulumi.Input<String?>? settings,

  /// Specifies the type of the extension. For example `CustomScriptExtension` or `AzureMonitorLinuxAgent`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,

  /// Specifies the version of the script handler.
  ///
  /// &gt; **Note:** `typeHandlerVersion` cannot be set when `automaticUpgradeEnabled` is set to `true`.
  final pulumi.Input<String?>? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcSettingId': arcSettingId,
      'autoUpgradeMinorVersionEnabled': ?autoUpgradeMinorVersionEnabled,
      'automaticUpgradeEnabled': ?automaticUpgradeEnabled,
      'name': ?name,
      'protectedSettings': ?protectedSettings,
      'publisher': publisher,
      'settings': ?settings,
      'type': type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcSettingId: pulumi.decodeInput(
        map['arcSettingId'],
        pulumi.decodeString,
      ),
      autoUpgradeMinorVersionEnabled: pulumi.decodeOptionalInput(
        map['autoUpgradeMinorVersionEnabled'],
        pulumi.decodeBool,
      ),
      automaticUpgradeEnabled: pulumi.decodeOptionalInput(
        map['automaticUpgradeEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptionalInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
