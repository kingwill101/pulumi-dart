// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Preferences related to the shipment logistics of the sku
class const TransportPreferencesResponse({
  /// Read only property which indicates whether transport preferences has been updated or not after device is prepared.
  required final pulumi.Input<bool> isUpdated,

  /// Indicates Shipment Logistics type that the customer preferred.
  required final pulumi.Input<String> preferredShipmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isUpdated': isUpdated,
      'preferredShipmentType': preferredShipmentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isUpdated: pulumi.decodeInput(map['isUpdated'], pulumi.decodeBool),
      preferredShipmentType: pulumi.decodeInput(
        map['preferredShipmentType'],
        pulumi.decodeString,
      ),
    );
  }
}
