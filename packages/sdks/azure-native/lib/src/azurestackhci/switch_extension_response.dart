// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This represents extensions installed on virtualSwitch.
class const SwitchExtensionResponse({
  /// This represents whether extension is enabled on virtualSwitch.
  required final pulumi.Input<bool> extensionEnabled,

  /// This will show extension name for virtualSwitch.
  required final pulumi.Input<String> extensionName,

  /// Unique identifier for virtualSwitch.
  required final pulumi.Input<String> switchId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionEnabled': extensionEnabled,
      'extensionName': extensionName,
      'switchId': switchId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionEnabled: pulumi.decodeInput(
        map['extensionEnabled'],
        pulumi.decodeBool,
      ),
      extensionName: pulumi.decodeInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      switchId: pulumi.decodeInput(map['switchId'], pulumi.decodeString),
    );
  }
}
