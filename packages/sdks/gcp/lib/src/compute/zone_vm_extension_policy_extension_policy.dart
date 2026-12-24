// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneVmExtensionPolicyExtensionPolicy({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> extensionName,

  /// The specific version of the extension to install.
  final pulumi.Input<String?>? pinnedVersion,

  /// String-based configuration data for the extension.
  final pulumi.Input<String?>? stringConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionName': extensionName,
      'pinnedVersion': ?pinnedVersion,
      'stringConfig': ?stringConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionName: pulumi.decodeInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      pinnedVersion: pulumi.decodeOptionalInput(
        map['pinnedVersion'],
        pulumi.decodeString,
      ),
      stringConfig: pulumi.decodeOptionalInput(
        map['stringConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
