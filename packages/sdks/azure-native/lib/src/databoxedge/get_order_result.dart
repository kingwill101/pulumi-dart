// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_response.dart';
import 'contact_details_response.dart';
import 'order_status_response.dart';
import 'system_data_response.dart';
import 'tracking_info_response.dart';

/// Result data returned by getOrder.
class const GetOrderResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The contact details.
  final ContactDetailsResponse? contactInformation,

  /// Current status of the order.
  final OrderStatusResponse? currentStatus,

  /// Tracking information for the package delivered to the customer whether it has an original or a replacement device.
  final List<TrackingInfoResponse>? deliveryTrackingInfo,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// It specify the order api version.
  final String? kind,

  /// The object name.
  final String? name,

  /// List of status changes in the order.
  final List<OrderStatusResponse>? orderHistory,

  /// It specify the order resource id.
  final String? orderId,

  /// Tracking information for the package returned from the customer whether it has an original or a replacement device.
  final List<TrackingInfoResponse>? returnTrackingInfo,

  /// Serial number of the device.
  final String? serialNumber,

  /// ShipmentType of the order
  final String? shipmentType,

  /// The shipping address.
  final AddressResponse? shippingAddress,

  /// Metadata pertaining to creation and last modification of Order
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contactInformation': ?contactInformation?.toMap(),
      'currentStatus': ?currentStatus?.toMap(),
      'deliveryTrackingInfo': ?switch (deliveryTrackingInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TrackingInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'orderHistory': ?switch (orderHistory) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<OrderStatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'orderId': ?orderId,
      'returnTrackingInfo': ?switch (returnTrackingInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TrackingInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'serialNumber': ?serialNumber,
      'shipmentType': ?shipmentType,
      'shippingAddress': ?shippingAddress?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contactInformation: pulumi.decodeNullableObject(
        map['contactInformation'],
        ContactDetailsResponse.fromMap,
      ),
      currentStatus: pulumi.decodeNullableObject(
        map['currentStatus'],
        OrderStatusResponse.fromMap,
      ),
      deliveryTrackingInfo: pulumi.decodeOptional(
        map['deliveryTrackingInfo'],
        (value) => pulumi.decodeObjectList(value, TrackingInfoResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orderHistory: pulumi.decodeOptional(
        map['orderHistory'],
        (value) => pulumi.decodeObjectList(value, OrderStatusResponse.fromMap),
      ),
      orderId: pulumi.decodeOptional(map['orderId'], pulumi.decodeString),
      returnTrackingInfo: pulumi.decodeOptional(
        map['returnTrackingInfo'],
        (value) => pulumi.decodeObjectList(value, TrackingInfoResponse.fromMap),
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      shipmentType: pulumi.decodeOptional(
        map['shipmentType'],
        pulumi.decodeString,
      ),
      shippingAddress: pulumi.decodeNullableObject(
        map['shippingAddress'],
        AddressResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
