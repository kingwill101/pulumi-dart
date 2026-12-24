// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'preferences.dart';
import 'product_details.dart';
import 'site_details.dart';

/// Order item details.
class const OrderItemDetails({
  /// Additional notification email list.
  final pulumi.Input<List<String>?>? notificationEmailList,

  /// Defines the mode of the Order item.
  final pulumi.Input<dynamic>? orderItemMode,

  /// Order item type.
  required final pulumi.Input<dynamic> orderItemType,

  /// Customer notification Preferences.
  final pulumi.Input<Preferences?>? preferences,

  /// Represents product details.
  required final pulumi.Input<ProductDetails> productDetails,

  /// Site Related Details.
  final pulumi.Input<SiteDetails?>? siteDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificationEmailList': ?notificationEmailList,
      'orderItemMode': ?orderItemMode,
      'orderItemType': orderItemType,
      'preferences':
          ?pulumi.Input.mapOptionalInputValue<
            Preferences,
            Map<String, dynamic>
          >(preferences, (value) => value.toMap()),
      'productDetails':
          pulumi.Input.mapInputValue<ProductDetails, Map<String, dynamic>>(
            productDetails,
            (value) => value.toMap(),
          ),
      'siteDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteDetails,
            Map<String, dynamic>
          >(siteDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notificationEmailList: pulumi.decodeOptionalInput(
        map['notificationEmailList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orderItemMode: pulumi.decodeOptionalInput(
        map['orderItemMode'],
        (value) => value,
      ),
      orderItemType: pulumi.decodeInput(map['orderItemType'], (value) => value),
      preferences: pulumi.decodeOptionalObjectInput(
        map['preferences'],
        Preferences.fromMap,
      ),
      productDetails: pulumi.decodeObjectInput(
        map['productDetails'],
        ProductDetails.fromMap,
      ),
      siteDetails: pulumi.decodeOptionalObjectInput(
        map['siteDetails'],
        SiteDetails.fromMap,
      ),
    );
  }
}
