// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the security settings like secure boot and vTPM used while creating the virtual machine. Minimum api-version: 2020-12-01.
class const UefiSettingsResponse({
  /// Specifies whether secure boot should be enabled on the virtual machine. Minimum compute api-version: 2020-12-01.
  final pulumi.Input<bool?>? secureBootEnabled,

  /// Specifies whether vTPM should be enabled on the virtual machine. Minimum compute api-version: 2020-12-01.
  final pulumi.Input<bool?>? vTpmEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secureBootEnabled': ?secureBootEnabled,
      'vTpmEnabled': ?vTpmEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secureBootEnabled: pulumi.decodeOptionalInput(
        map['secureBootEnabled'],
        pulumi.decodeBool,
      ),
      vTpmEnabled: pulumi.decodeOptionalInput(
        map['vTpmEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
