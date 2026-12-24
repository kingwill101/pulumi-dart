// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeDataProtectionAdvancedRansomware({
  /// Whether the Advanced Ransomware Protection feature is enabled.
  required final pulumi.Input<bool> protectionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'protectionEnabled': protectionEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protectionEnabled: pulumi.decodeInput(
        map['protectionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
