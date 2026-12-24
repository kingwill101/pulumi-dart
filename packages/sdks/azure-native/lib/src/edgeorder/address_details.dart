// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_properties.dart';

/// Address details for an order item.
class const AddressDetails({
  /// Customer address and contact details.
  required final pulumi.Input<AddressProperties> forwardAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardAddress':
          pulumi.Input.mapInputValue<AddressProperties, Map<String, dynamic>>(
            forwardAddress,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardAddress: pulumi.decodeObjectInput(
        map['forwardAddress'],
        AddressProperties.fromMap,
      ),
    );
  }
}
