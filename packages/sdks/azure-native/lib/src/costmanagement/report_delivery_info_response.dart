// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_delivery_destination_response.dart';

/// The delivery information associated with a report.
class const ReportDeliveryInfoResponse({
  /// Has destination for the report being delivered.
  required final pulumi.Input<ReportDeliveryDestinationResponse> destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            ReportDeliveryDestinationResponse,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ReportDeliveryDestinationResponse.fromMap,
      ),
    );
  }
}
