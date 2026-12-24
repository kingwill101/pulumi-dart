// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_forward_address_pci.dart';

class const NetworkForwardAddress({
  /// Configures forwarding for PCI addresses.
  final pulumi.Input<NetworkForwardAddressPci?>? pci,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pci':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkForwardAddressPci,
            Map<String, dynamic>
          >(pci, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pci: pulumi.decodeOptionalObjectInput(
        map['pci'],
        NetworkForwardAddressPci.fromMap,
      ),
    );
  }
}
