// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class VirtualMachinePropertiesResponseUefiSettings {
  /// Specifies whether secure boot should be enabled on the virtual machine.
  final pulumi.Input<bool?>? secureBootEnabled;

  /// Creates a new [VirtualMachinePropertiesResponseUefiSettings].
  /// [secureBootEnabled] Specifies whether secure boot should be enabled on the virtual machine.
  new({pulumi.Input<bool?>? secureBootEnabled})
    : secureBootEnabled = secureBootEnabled ?? pulumi.Input.fromValue(false);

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
