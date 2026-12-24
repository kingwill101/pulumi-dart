// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetExtension({
  /// Specifies whether or not to use the latest minor version available.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// Specifies the name of the extension.
  required final pulumi.Input<String> name,

  /// The protectedSettings passed to the extension, like settings, these are specified as a JSON object in a string.
  final pulumi.Input<String?>? protectedSettings,

  /// Specifies a dependency array of extensions required to be executed before, the array stores the name of each extension.
  final pulumi.Input<List<String>?>? provisionAfterExtensions,

  /// The publisher of the extension, available publishers can be found by using the Azure CLI.
  required final pulumi.Input<String> publisher,

  /// The settings passed to the extension, these are specified as a JSON object in a string.
  final pulumi.Input<String?>? settings,

  /// The type of extension, available types for a publisher can be found using the Azure CLI.
  required final pulumi.Input<String> type,

  /// Specifies the version of the extension to use, available versions can be found using the Azure CLI.
  required final pulumi.Input<String> typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'name': name,
      'protectedSettings': ?protectedSettings,
      'provisionAfterExtensions': ?provisionAfterExtensions,
      'publisher': publisher,
      'settings': ?settings,
      'type': type,
      'typeHandlerVersion': typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeMinorVersion: pulumi.decodeOptionalInput(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        pulumi.decodeString,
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
    );
  }
}
