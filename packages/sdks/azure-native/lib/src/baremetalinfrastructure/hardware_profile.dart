// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the hardware settings for the Azure Bare Metal Instance.
class const HardwareProfile({
  /// Specifies the Azure Bare Metal Instance SKU.
  final pulumi.Input<dynamic>? azureBareMetalInstanceSize,

  /// Name of the hardware type (vendor and/or their product name)
  final pulumi.Input<dynamic>? hardwareType,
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
        (value) => value,
      ),
      hardwareType: pulumi.decodeOptionalInput(
        map['hardwareType'],
        (value) => value,
      ),
    );
  }
}
