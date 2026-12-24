// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSpiceListenerNetwork({
  /// Sets the network address for the Spice network listener.
  final pulumi.Input<String?>? address,

  /// Specifies the network to which the Spice listener belongs.
  final pulumi.Input<String?>? network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'network': ?network};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
    );
  }
}
