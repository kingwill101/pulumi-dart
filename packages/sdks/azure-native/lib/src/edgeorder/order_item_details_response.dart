// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'forward_shipping_details_response.dart';
import 'preferences_response.dart';
import 'product_details_response.dart';
import 'resource_provider_details_response.dart';
import 'reverse_shipping_details_response.dart';
import 'site_details_response.dart';
import 'stage_details_response.dart';

/// Order item details.
class const OrderItemDetailsResponse({
  /// Cancellation reason.
  required final pulumi.Input<String> cancellationReason,

  /// Describes whether the order item is cancellable or not.
  required final pulumi.Input<String> cancellationStatus,

  /// Current Order item Status.
  required final pulumi.Input<StageDetailsResponse> currentStage,

  /// Describes whether the order item is deletable or not.
  required final pulumi.Input<String> deletionStatus,

  /// Top level error for the job.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// Forward Package Shipping details.
  required final pulumi.Input<ForwardShippingDetailsResponse>
  forwardShippingDetails,

  /// List of parent RP details supported for configuration.
  required final pulumi.Input<List<ResourceProviderDetailsResponse>>
  managementRpDetailsList,

  /// Additional notification email list.
  final pulumi.Input<List<String>?>? notificationEmailList,

  /// Defines the mode of the Order item.
  final pulumi.Input<String?>? orderItemMode,

  /// Order item status history.
  required final pulumi.Input<List<StageDetailsResponse>> orderItemStageHistory,

  /// Order item type.
  required final pulumi.Input<String> orderItemType,

  /// Customer notification Preferences.
  final pulumi.Input<PreferencesResponse?>? preferences,

  /// Represents product details.
  required final pulumi.Input<ProductDetailsResponse> productDetails,

  /// Return reason.
  required final pulumi.Input<String> returnReason,

  /// Describes whether the order item is returnable or not.
  required final pulumi.Input<String> returnStatus,

  /// Reverse Package Shipping details.
  required final pulumi.Input<ReverseShippingDetailsResponse>
  reverseShippingDetails,

  /// Site Related Details.
  final pulumi.Input<SiteDetailsResponse?>? siteDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cancellationReason': cancellationReason,
      'cancellationStatus': cancellationStatus,
      'currentStage':
          pulumi.Input.mapInputValue<
            StageDetailsResponse,
            Map<String, dynamic>
          >(currentStage, (value) => value.toMap()),
      'deletionStatus': deletionStatus,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'forwardShippingDetails':
          pulumi.Input.mapInputValue<
            ForwardShippingDetailsResponse,
            Map<String, dynamic>
          >(forwardShippingDetails, (value) => value.toMap()),
      'managementRpDetailsList':
          pulumi.Input.mapInputValue<
            List<ResourceProviderDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            managementRpDetailsList,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationEmailList': ?notificationEmailList,
      'orderItemMode': ?orderItemMode,
      'orderItemStageHistory':
          pulumi.Input.mapInputValue<
            List<StageDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            orderItemStageHistory,
            (value) =>
                pulumi.Input.encodeList<
                  StageDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'orderItemType': orderItemType,
      'preferences':
          ?pulumi.Input.mapOptionalInputValue<
            PreferencesResponse,
            Map<String, dynamic>
          >(preferences, (value) => value.toMap()),
      'productDetails':
          pulumi.Input.mapInputValue<
            ProductDetailsResponse,
            Map<String, dynamic>
          >(productDetails, (value) => value.toMap()),
      'returnReason': returnReason,
      'returnStatus': returnStatus,
      'reverseShippingDetails':
          pulumi.Input.mapInputValue<
            ReverseShippingDetailsResponse,
            Map<String, dynamic>
          >(reverseShippingDetails, (value) => value.toMap()),
      'siteDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteDetailsResponse,
            Map<String, dynamic>
          >(siteDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cancellationReason: pulumi.decodeInput(
        map['cancellationReason'],
        pulumi.decodeString,
      ),
      cancellationStatus: pulumi.decodeInput(
        map['cancellationStatus'],
        pulumi.decodeString,
      ),
      currentStage: pulumi.decodeObjectInput(
        map['currentStage'],
        StageDetailsResponse.fromMap,
      ),
      deletionStatus: pulumi.decodeInput(
        map['deletionStatus'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      forwardShippingDetails: pulumi.decodeObjectInput(
        map['forwardShippingDetails'],
        ForwardShippingDetailsResponse.fromMap,
      ),
      managementRpDetailsList: pulumi.decodeInput(
        map['managementRpDetailsList'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderDetailsResponse.fromMap,
        ),
      ),
      notificationEmailList: pulumi.decodeOptionalInput(
        map['notificationEmailList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      orderItemMode: pulumi.decodeOptionalInput(
        map['orderItemMode'],
        pulumi.decodeString,
      ),
      orderItemStageHistory: pulumi.decodeInput(
        map['orderItemStageHistory'],
        (value) => pulumi.decodeObjectList(value, StageDetailsResponse.fromMap),
      ),
      orderItemType: pulumi.decodeInput(
        map['orderItemType'],
        pulumi.decodeString,
      ),
      preferences: pulumi.decodeOptionalObjectInput(
        map['preferences'],
        PreferencesResponse.fromMap,
      ),
      productDetails: pulumi.decodeObjectInput(
        map['productDetails'],
        ProductDetailsResponse.fromMap,
      ),
      returnReason: pulumi.decodeInput(
        map['returnReason'],
        pulumi.decodeString,
      ),
      returnStatus: pulumi.decodeInput(
        map['returnStatus'],
        pulumi.decodeString,
      ),
      reverseShippingDetails: pulumi.decodeObjectInput(
        map['reverseShippingDetails'],
        ReverseShippingDetailsResponse.fromMap,
      ),
      siteDetails: pulumi.decodeOptionalObjectInput(
        map['siteDetails'],
        SiteDetailsResponse.fromMap,
      ),
    );
  }
}
