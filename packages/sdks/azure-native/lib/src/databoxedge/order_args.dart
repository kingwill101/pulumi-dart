// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address.dart';
import 'contact_details.dart';

/// {@template pulumi_databoxedge_order_args_doc}
/// The set of arguments for Order.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_order_args_doc}
class const OrderArgs({
  /// The contact details.
  required final pulumi.Input<ContactDetails> contactInformation,

  /// The order details of a device.
  required final pulumi.Input<String> deviceName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// ShipmentType of the order
  final pulumi.Input<dynamic>? shipmentType,

  /// The shipping address.
  final pulumi.Input<Address?>? shippingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactInformation':
          pulumi.Input.mapInputValue<ContactDetails, Map<String, dynamic>>(
            contactInformation,
            (value) => value.toMap(),
          ),
      'deviceName': deviceName,
      'resourceGroupName': resourceGroupName,
      'shipmentType': ?shipmentType,
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<Address, Map<String, dynamic>>(
            shippingAddress,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactInformation: pulumi.decodeObjectInput(
        map['contactInformation'],
        ContactDetails.fromMap,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shipmentType: pulumi.decodeOptionalInput(
        map['shipmentType'],
        (value) => value,
      ),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        Address.fromMap,
      ),
    );
  }
}
