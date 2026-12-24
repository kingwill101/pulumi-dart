// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tracking_info_response.dart';

/// Represents a single status change.
class const OrderStatusResponse({
  /// Dictionary to hold generic information which is not stored
  /// by the already existing properties
  required final pulumi.Input<Map<String, String>> additionalOrderDetails,

  /// Comments related to this status change.
  final pulumi.Input<String?>? comments,

  /// Status of the order as per the allowed status types.
  required final pulumi.Input<String> status,

  /// Tracking information related to the state in the ordering flow
  required final pulumi.Input<TrackingInfoResponse> trackingInformation,

  /// Time of status update.
  required final pulumi.Input<String> updateDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalOrderDetails': additionalOrderDetails,
      'comments': ?comments,
      'status': status,
      'trackingInformation':
          pulumi.Input.mapInputValue<
            TrackingInfoResponse,
            Map<String, dynamic>
          >(trackingInformation, (value) => value.toMap()),
      'updateDateTime': updateDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalOrderDetails: pulumi.decodeInput(
        map['additionalOrderDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      trackingInformation: pulumi.decodeObjectInput(
        map['trackingInformation'],
        TrackingInfoResponse.fromMap,
      ),
      updateDateTime: pulumi.decodeInput(
        map['updateDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
