// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceTarget({
  /// Specifies the device associated with the target interface.
  required final pulumi.Input<String> dev,

  /// Controls whether the target interface is managed by the virtual network.
  final pulumi.Input<bool?>? managed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dev': dev, 'managed': ?managed};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dev: pulumi.decodeInput(map['dev'], pulumi.decodeString),
      managed: pulumi.decodeOptionalInput(map['managed'], pulumi.decodeBool),
    );
  }
}
