// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the hardware settings for the Azure Bare Metal Instance.
class const HardwareProfileResponse({
  /// Specifies the Azure Bare Metal Instance SKU.
  final pulumi.Input<String?>? azureBareMetalInstanceSize,

  /// Name of the hardware type (vendor and/or their product name)
  final pulumi.Input<String?>? hardwareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBareMetalInstanceSize': ?azureBareMetalInstanceSize,
      'hardwareType': ?hardwareType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBareMetalInstanceSize: pulumi.decodeOptionalInput(
        map['azureBareMetalInstanceSize'],
        pulumi.decodeString,
      ),
      hardwareType: pulumi.decodeOptionalInput(
        map['hardwareType'],
        pulumi.decodeString,
      ),
    );
  }
}
