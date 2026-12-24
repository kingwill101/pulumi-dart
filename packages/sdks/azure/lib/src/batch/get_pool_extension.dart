// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolExtension({
  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true.
  required final pulumi.Input<bool> autoUpgradeMinorVersion,

  /// The name of the Batch pool.
  required final pulumi.Input<String> name,

  /// The extension can contain either `protectedSettings` or `provisionAfterExtensions` or no protected settings at all.
  required final pulumi.Input<String> protectedSettings,

  /// The collection of extension names. Collection of extension names after which this extension needs to be provisioned.
  required final pulumi.Input<List<String>> provisionAfterExtensions,

  /// The name of the extension handler publisher.The name of the extension handler publisher.
  required final pulumi.Input<String> publisher,

  /// JSON formatted public settings for the extension.
  required final pulumi.Input<String> settingsJson,

  /// The type of container configuration.
  required final pulumi.Input<String> type,

  /// The version of script handler.
  required final pulumi.Input<String> typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': autoUpgradeMinorVersion,
      'name': name,
      'protectedSettings': protectedSettings,
      'provisionAfterExtensions': provisionAfterExtensions,
      'publisher': publisher,
      'settingsJson': settingsJson,
      'type': type,
      'typeHandlerVersion': typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeMinorVersion: pulumi.decodeInput(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeInput(
        map['protectedSettings'],
        pulumi.decodeString,
      ),
      provisionAfterExtensions: pulumi.decodeInput(
        map['provisionAfterExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      settingsJson: pulumi.decodeInput(
        map['settingsJson'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
