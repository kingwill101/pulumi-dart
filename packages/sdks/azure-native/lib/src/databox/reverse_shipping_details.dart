// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_info.dart';
import 'shipping_address.dart';

/// Reverse Shipping Address and contact details for a job.
class const ReverseShippingDetails({
  /// Contact Info.
  final pulumi.Input<ContactInfo?>? contactDetails,

  /// Shipping address where customer wishes to receive the device.
  final pulumi.Input<ShippingAddress?>? shippingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ContactInfo,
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
      contactDetails: pulumi.decodeOptionalObjectInput(
        map['contactDetails'],
        ContactInfo.fromMap,
      ),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ShippingAddress.fromMap,
      ),
    );
  }
}
