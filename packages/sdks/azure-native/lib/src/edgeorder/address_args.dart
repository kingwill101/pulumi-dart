// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details.dart';
import 'shipping_address.dart';

/// {@template pulumi_edgeorder_address_args_doc}
/// The set of arguments for Address.
/// {@endtemplate}
/// {@macro pulumi_edgeorder_address_args_doc}
class const AddressArgs({
  /// Type of address based on its usage context.
  final pulumi.Input<dynamic>? addressClassification,

  /// The name of the address Resource within the specified resource group. address names must be between 3 and 24 characters in length and use any alphanumeric and underscore only.
  final pulumi.Input<String?>? addressName,

  /// Contact details for the address.
  final pulumi.Input<ContactDetails?>? contactDetails,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Shipping details for the address.
  final pulumi.Input<ShippingAddress?>? shippingAddress,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressClassification': ?addressClassification,
      'addressName': ?addressName,
      'contactDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ContactDetails,
            Map<String, dynamic>
          >(contactDetails, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ShippingAddress,
            Map<String, dynamic>
          >(shippingAddress, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressClassification: pulumi.decodeOptionalInput(
        map['addressClassification'],
        (value) => value,
      ),
      addressName: pulumi.decodeOptionalInput(
        map['addressName'],
        pulumi.decodeString,
      ),
      contactDetails: pulumi.decodeOptionalObjectInput(
        map['contactDetails'],
        ContactDetails.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ShippingAddress.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
