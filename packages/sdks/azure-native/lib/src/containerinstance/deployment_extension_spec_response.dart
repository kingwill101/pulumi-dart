// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Extension sidecars to be added to the deployment.
class const DeploymentExtensionSpecResponse({
  /// Type of extension to be added.
  required final pulumi.Input<String> extensionType,

  /// Name of the extension.
  required final pulumi.Input<String> name,

  /// Protected settings for the extension.
  final pulumi.Input<dynamic>? protectedSettings,

  /// Settings for the extension.
  final pulumi.Input<dynamic>? settings,

  /// Version of the extension being used.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionType': extensionType,
      'name': name,
      'protectedSettings': ?protectedSettings,
      'settings': ?settings,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionType: pulumi.decodeInput(
        map['extensionType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        (value) => value,
      ),
      settings: pulumi.decodeOptionalInput(map['settings'], (value) => value),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
