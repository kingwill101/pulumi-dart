// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkForwardAddressPci({
  /// Specifies the bus number for the PCI forwarding address.
  final pulumi.Input<double?>? bus,

  /// Sets the domain ID for the PCI forwarding address.
  final pulumi.Input<double?>? domain,

  /// Defines the function number for the PCI forwarding address.
  final pulumi.Input<double?>? function,

  /// Specifies the slot number for the PCI forwarding address.
  final pulumi.Input<double?>? slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bus': ?bus,
      'domain': ?domain,
      'function': ?function,
      'slot': ?slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeNumber),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeNumber),
      function: pulumi.decodeOptionalInput(
        map['function'],
        pulumi.decodeNumber,
      ),
      slot: pulumi.decodeOptionalInput(map['slot'], pulumi.decodeNumber),
    );
  }
}
