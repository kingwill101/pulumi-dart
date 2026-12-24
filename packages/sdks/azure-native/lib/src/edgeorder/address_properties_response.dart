// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details_response.dart';
import 'shipping_address_response.dart';

/// Address Properties.
class const AddressPropertiesResponse({
  /// Type of address based on its usage context.
  final pulumi.Input<String?>? addressClassification,

  /// Status of address validation.
  required final pulumi.Input<String> addressValidationStatus,

  /// Contact details for the address.
  final pulumi.Input<ContactDetailsResponse?>? contactDetails,

  /// Provisioning state
  required final pulumi.Input<String> provisioningState,

  /// Shipping details for the address.
  final pulumi.Input<ShippingAddressResponse?>? shippingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressClassification': ?addressClassification,
      'addressValidationStatus': addressValidationStatus,
      'contactDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ContactDetailsResponse,
            Map<String, dynamic>
          >(contactDetails, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ShippingAddressResponse,
            Map<String, dynamic>
          >(shippingAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressClassification: pulumi.decodeOptionalInput(
        map['addressClassification'],
        pulumi.decodeString,
      ),
      addressValidationStatus: pulumi.decodeInput(
        map['addressValidationStatus'],
        pulumi.decodeString,
      ),
      contactDetails: pulumi.decodeOptionalObjectInput(
        map['contactDetails'],
        ContactDetailsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ShippingAddressResponse.fromMap,
      ),
    );
  }
}
