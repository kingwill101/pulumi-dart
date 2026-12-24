// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_offer_response.dart';

class const CapacityReservationGroupResponse({
  /// Offer used by this capacity reservation group.
  final pulumi.Input<ServerlessOfferResponse?>? offer,

  /// [Required] Specifies the amount of capacity to reserve.
  required final pulumi.Input<int> reservedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offer':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessOfferResponse,
            Map<String, dynamic>
          >(offer, (value) => value.toMap()),
      'reservedCapacity': reservedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offer: pulumi.decodeOptionalObjectInput(
        map['offer'],
        ServerlessOfferResponse.fromMap,
      ),
      reservedCapacity: pulumi.decodeInput(
        map['reservedCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
