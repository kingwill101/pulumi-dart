// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_properties_response.dart';

/// Address details for an order item.
class const AddressDetailsResponse({
  /// Customer address and contact details.
  required final pulumi.Input<AddressPropertiesResponse> forwardAddress,

  /// Return shipping address.
  required final pulumi.Input<AddressPropertiesResponse> returnAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardAddress':
          pulumi.Input.mapInputValue<
            AddressPropertiesResponse,
            Map<String, dynamic>
          >(forwardAddress, (value) => value.toMap()),
      'returnAddress':
          pulumi.Input.mapInputValue<
            AddressPropertiesResponse,
            Map<String, dynamic>
          >(returnAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardAddress: pulumi.decodeObjectInput(
        map['forwardAddress'],
        AddressPropertiesResponse.fromMap,
      ),
      returnAddress: pulumi.decodeObjectInput(
        map['returnAddress'],
        AddressPropertiesResponse.fromMap,
      ),
    );
  }
}
