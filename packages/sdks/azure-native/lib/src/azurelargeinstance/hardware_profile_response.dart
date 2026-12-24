// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the hardware settings for the Azure Large Instance.
class const HardwareProfileResponse({
  /// Specifies the Azure Large Instance SKU.
  final pulumi.Input<String?>? azureLargeInstanceSize,

  /// Name of the hardware type (vendor and/or their product name)
  final pulumi.Input<String?>? hardwareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLargeInstanceSize': ?azureLargeInstanceSize,
      'hardwareType': ?hardwareType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLargeInstanceSize: pulumi.decodeOptionalInput(
        map['azureLargeInstanceSize'],
        pulumi.decodeString,
      ),
      hardwareType: pulumi.decodeOptionalInput(
        map['hardwareType'],
        pulumi.decodeString,
      ),
    );
  }
}
