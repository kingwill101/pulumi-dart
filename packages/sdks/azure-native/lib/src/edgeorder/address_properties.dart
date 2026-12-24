// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details.dart';
import 'shipping_address.dart';

/// Address Properties.
class const AddressProperties({
  /// Type of address based on its usage context.
  final pulumi.Input<dynamic>? addressClassification,

  /// Contact details for the address.
  final pulumi.Input<ContactDetails?>? contactDetails,

  /// Shipping details for the address.
  final pulumi.Input<ShippingAddress?>? shippingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressClassification': ?addressClassification,
      'contactDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ContactDetails,
            Map<String, dynamic>
          >(contactDetails, (value) => value.toMap()),
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ShippingAddress,
            Map<String, dynamic>
          >(shippingAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressClassification: pulumi.decodeOptionalInput(
        map['addressClassification'],
        (value) => value,
      ),
      contactDetails: pulumi.decodeOptionalObjectInput(
        map['contactDetails'],
        ContactDetails.fromMap,
      ),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ShippingAddress.fromMap,
      ),
    );
  }
}
