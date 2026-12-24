// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_meter_details_response.dart';

/// Cost information for the product system.
class const CostInformationResponse({
  /// Default url to display billing information.
  required final pulumi.Input<String> billingInfoUrl,

  /// Details on the various billing aspects for the product system.
  required final pulumi.Input<List<BillingMeterDetailsResponse>>
  billingMeterDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingInfoUrl': billingInfoUrl,
      'billingMeterDetails':
          pulumi.Input.mapInputValue<
            List<BillingMeterDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            billingMeterDetails,
            (value) =>
                pulumi.Input.encodeList<
                  BillingMeterDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingInfoUrl: pulumi.decodeInput(
        map['billingInfoUrl'],
        pulumi.decodeString,
      ),
      billingMeterDetails: pulumi.decodeInput(
        map['billingMeterDetails'],
        (value) =>
            pulumi.decodeObjectList(value, BillingMeterDetailsResponse.fromMap),
      ),
    );
  }
}
