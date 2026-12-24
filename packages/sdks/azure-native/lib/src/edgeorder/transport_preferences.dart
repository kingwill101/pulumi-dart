// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Preferences related to the shipment logistics of the sku.
class const TransportPreferences({
  /// Indicates Shipment Logistics type that the customer preferred.
  required final pulumi.Input<dynamic> preferredShipmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'preferredShipmentType': preferredShipmentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredShipmentType: pulumi.decodeInput(
        map['preferredShipmentType'],
        (value) => value,
      ),
    );
  }
}
