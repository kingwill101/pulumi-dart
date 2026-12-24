// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolSourceAdapterParentAddrAddress({
  /// Specifies the bus identifier for the parent address.
  final pulumi.Input<double?>? bus,

  /// Defines the domain associated with the parent address of the adapter.
  final pulumi.Input<double?>? domain,

  /// Configures the function field for the address of the adapter's parent device.
  final pulumi.Input<double?>? function,

  /// Indicates the slot number for the adapter's parent address.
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
