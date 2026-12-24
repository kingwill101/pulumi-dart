// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies Windows operating system settings on the virtual machine.
class const WindowsConfigurationResponse({
  /// The OS Type
  /// Expected value is 'Windows'.
  required final pulumi.Input<String> osType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'osType': osType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(osType: pulumi.decodeInput(map['osType'], pulumi.decodeString));
  }
}
