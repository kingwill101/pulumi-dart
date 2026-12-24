// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineManagerVirtualMachineInstanceOperatingSystem({
  /// The admin password of the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? adminPassword,

  /// The computer name of the Virtual Machine. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? computerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'computerName': ?computerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
    );
  }
}
