// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Datacenter address for given storage location.
class const DatacenterAddressLocationResponseResponse({
  /// Special instruction for shipping
  required final pulumi.Input<String> additionalShippingInformation,

  /// Address type
  required final pulumi.Input<String> addressType,

  /// City name
  required final pulumi.Input<String> city,

  /// Company name
  required final pulumi.Input<String> company,

  /// Contact person name
  required final pulumi.Input<String> contactPersonName,

  /// name of the country
  required final pulumi.Input<String> country,

  /// Azure Location where the Data Center serves primarily.
  required final pulumi.Input<String> dataCenterAzureLocation,

  /// Data center address type
  /// Expected value is 'DatacenterAddressLocation'.
  required final pulumi.Input<String> datacenterAddressType,

  /// Phone number
  required final pulumi.Input<String> phone,

  /// Phone extension
  required final pulumi.Input<String> phoneExtension,

  /// name of the state
  required final pulumi.Input<String> state,

  /// Street address line 1
  required final pulumi.Input<String> street1,

  /// Street address line 2
  required final pulumi.Input<String> street2,

  /// Street address line 3
  required final pulumi.Input<String> street3,

  /// List of supported carriers for return shipment.
  required final pulumi.Input<List<String>> supportedCarriersForReturnShipment,

  /// Zip code
  required final pulumi.Input<String> zip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalShippingInformation': additionalShippingInformation,
      'addressType': addressType,
      'city': city,
      'company': company,
      'contactPersonName': contactPersonName,
      'country': country,
      'dataCenterAzureLocation': dataCenterAzureLocation,
      'datacenterAddressType': datacenterAddressType,
      'phone': phone,
      'phoneExtension': phoneExtension,
      'state': state,
      'street1': street1,
      'street2': street2,
      'street3': street3,
      'supportedCarriersForReturnShipment': supportedCarriersForReturnShipment,
      'zip': zip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalShippingInformation: pulumi.decodeInput(
        map['additionalShippingInformation'],
        pulumi.decodeString,
      ),
      addressType: pulumi.decodeInput(map['addressType'], pulumi.decodeString),
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      company: pulumi.decodeInput(map['company'], pulumi.decodeString),
      contactPersonName: pulumi.decodeInput(
        map['contactPersonName'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      dataCenterAzureLocation: pulumi.decodeInput(
        map['dataCenterAzureLocation'],
        pulumi.decodeString,
      ),
      datacenterAddressType: pulumi.decodeInput(
        map['datacenterAddressType'],
        pulumi.decodeString,
      ),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
      phoneExtension: pulumi.decodeInput(
        map['phoneExtension'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      street1: pulumi.decodeInput(map['street1'], pulumi.decodeString),
      street2: pulumi.decodeInput(map['street2'], pulumi.decodeString),
      street3: pulumi.decodeInput(map['street3'], pulumi.decodeString),
      supportedCarriersForReturnShipment: pulumi.decodeInput(
        map['supportedCarriersForReturnShipment'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zip: pulumi.decodeInput(map['zip'], pulumi.decodeString),
    );
  }
}
