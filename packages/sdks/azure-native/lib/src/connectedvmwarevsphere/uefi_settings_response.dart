// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the security settings like secure boot used while creating the virtual machine.
class const UefiSettingsResponse({
  /// Specifies whether secure boot should be enabled on the virtual machine.
  final pulumi.Input<bool?>? secureBootEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secureBootEnabled': ?secureBootEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secureBootEnabled: pulumi.decodeOptionalInput(
        map['secureBootEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
