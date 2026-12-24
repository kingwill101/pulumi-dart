// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSpiceListenerAddress({
  /// Sets the actual network address where the Spice listener will accept connections.
  final pulumi.Input<String?>? address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
    );
  }
}
