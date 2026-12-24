// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceBridge({
  /// Defines the name of the bridge device used by the network interface.
  required final pulumi.Input<String> bridge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bridge': bridge};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(bridge: pulumi.decodeInput(map['bridge'], pulumi.decodeString));
  }
}
