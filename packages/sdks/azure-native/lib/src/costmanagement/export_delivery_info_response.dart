// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_delivery_destination_response.dart';

/// The delivery information associated with a export.
class const ExportDeliveryInfoResponse({
  /// Has destination for the export being delivered.
  required final pulumi.Input<ExportDeliveryDestinationResponse> destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            ExportDeliveryDestinationResponse,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ExportDeliveryDestinationResponse.fromMap,
      ),
    );
  }
}
