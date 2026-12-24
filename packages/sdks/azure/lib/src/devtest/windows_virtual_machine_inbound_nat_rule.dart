// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineInboundNatRule({
  /// The Backend Port associated with this NAT Rule. Changing this forces a new resource to be created.
  required final pulumi.Input<int> backendPort,

  /// The frontend port associated with this Inbound NAT Rule.
  final pulumi.Input<int?>? frontendPort,

  /// The Protocol used for this NAT Rule. Possible values are `Tcp` and `Udp`.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': backendPort,
      'frontendPort': ?frontendPort,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeInput(map['backendPort'], pulumi.decodeInt),
      frontendPort: pulumi.decodeOptionalInput(
        map['frontendPort'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
