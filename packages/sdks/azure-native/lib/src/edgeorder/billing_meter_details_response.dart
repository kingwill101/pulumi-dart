// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'term_type_details_response.dart';

/// Holds billing meter details for each type of billing.
class const BillingMeterDetailsResponse({
  /// Frequency of recurrence.
  required final pulumi.Input<String> frequency,

  /// Represents MeterDetails.
  required final pulumi.Input<dynamic> meterDetails,

  /// Represents Metering type (eg one-time or recurrent).
  required final pulumi.Input<String> meteringType,

  /// Represents Billing type name.
  required final pulumi.Input<String> name,

  /// Represent Term Type details.
  required final pulumi.Input<TermTypeDetailsResponse> termTypeDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': frequency,
      'meterDetails': meterDetails,
      'meteringType': meteringType,
      'name': name,
      'termTypeDetails':
          pulumi.Input.mapInputValue<
            TermTypeDetailsResponse,
            Map<String, dynamic>
          >(termTypeDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      meterDetails: pulumi.decodeInput(map['meterDetails'], (value) => value),
      meteringType: pulumi.decodeInput(
        map['meteringType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      termTypeDetails: pulumi.decodeObjectInput(
        map['termTypeDetails'],
        TermTypeDetailsResponse.fromMap,
      ),
    );
  }
}
