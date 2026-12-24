// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_details.dart';
import 'order_item_details.dart';
import 'resource_identity.dart';

/// {@template pulumi_edgeorder_order_item_args_doc}
/// The set of arguments for OrderItem.
/// {@endtemplate}
/// {@macro pulumi_edgeorder_order_item_args_doc}
class const OrderItemArgs({
  /// Represents shipping and return address for order item.
  final pulumi.Input<AddressDetails?>? addressDetails,

  /// Msi identity of the resource
  final pulumi.Input<ResourceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Id of the order to which order item belongs to.
  required final pulumi.Input<String> orderId,

  /// Represents order item details.
  required final pulumi.Input<OrderItemDetails> orderItemDetails,

  /// The name of the order item.
  final pulumi.Input<String?>? orderItemName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressDetails':
          ?pulumi.Input.mapOptionalInputValue<
            AddressDetails,
            Map<String, dynamic>
          >(addressDetails, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'orderId': orderId,
      'orderItemDetails':
          pulumi.Input.mapInputValue<OrderItemDetails, Map<String, dynamic>>(
            orderItemDetails,
            (value) => value.toMap(),
          ),
      'orderItemName': ?orderItemName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressDetails: pulumi.decodeOptionalObjectInput(
        map['addressDetails'],
        AddressDetails.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      orderId: pulumi.decodeInput(map['orderId'], pulumi.decodeString),
      orderItemDetails: pulumi.decodeObjectInput(
        map['orderItemDetails'],
        OrderItemDetails.fromMap,
      ),
      orderItemName: pulumi.decodeOptionalInput(
        map['orderItemName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
