// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_info_response.dart';
import 'shipping_address_response.dart';

/// Reverse Shipping Address and contact details for a job.
class const ReverseShippingDetailsResponse({
  /// Contact Info.
  final pulumi.Input<ContactInfoResponse?>? contactDetails,

  /// A flag to indicate whether Reverse Shipping details are updated or not after device has been prepared.
  /// Read only field
  required final pulumi.Input<bool> isUpdated,

  /// Shipping address where customer wishes to receive the device.
  final pulumi.Input<ShippingAddressResponse?>? shippingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ContactInfoResponse,
            Map<String, dynamic>
          >(contactDetails, (value) => value.toMap()),
      'isUpdated': isUpdated,
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ShippingAddressResponse,
            Map<String, dynamic>
          >(shippingAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactDetails: pulumi.decodeOptionalObjectInput(
        map['contactDetails'],
        ContactInfoResponse.fromMap,
      ),
      isUpdated: pulumi.decodeInput(map['isUpdated'], pulumi.decodeBool),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ShippingAddressResponse.fromMap,
      ),
    );
  }
}
