import 'package:pulumi/pulumi.dart' as pulumi;

import 'pav2_meter_details_response.dart';
import 'purchase_meter_details_response.dart';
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
  /// Typed view of [meterDetails].
  pulumi.Output<BillingMeterDetailsResponseMeterDetailsUnion>
  get meterDetailsValue =>
      pulumi.decodeUnionInput<BillingMeterDetailsResponseMeterDetailsUnion>(
        meterDetails,
        BillingMeterDetailsResponseMeterDetailsUnion.fromValue,
      );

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

/// Typed variants selected by the 'billingType' wire property.
sealed class BillingMeterDetailsResponseMeterDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BillingMeterDetailsResponseMeterDetailsUnion item => item,
    Pav2MeterDetailsResponse item =>
      BillingMeterDetailsResponseMeterDetailsUnionAsPav2MeterDetailsResponse(
        item,
      ),
    PurchaseMeterDetailsResponse item =>
      BillingMeterDetailsResponseMeterDetailsUnionAsPurchaseMeterDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      BillingMeterDetailsResponseMeterDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid BillingMeterDetailsResponseMeterDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['billingType']) {
    'Pav2' =>
      BillingMeterDetailsResponseMeterDetailsUnionAsPav2MeterDetailsResponse(
        Pav2MeterDetailsResponse.fromMap(map),
      ),
    'Purchase' =>
      BillingMeterDetailsResponseMeterDetailsUnionAsPurchaseMeterDetailsResponse(
        PurchaseMeterDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown BillingMeterDetailsResponseMeterDetailsUnion discriminator',
    ),
  };
}

final class const BillingMeterDetailsResponseMeterDetailsUnionAsPav2MeterDetailsResponse(
  final Pav2MeterDetailsResponse value,
) extends BillingMeterDetailsResponseMeterDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'billingType': 'Pav2', ...value.toMap()};
}

final class const BillingMeterDetailsResponseMeterDetailsUnionAsPurchaseMeterDetailsResponse(
  final PurchaseMeterDetailsResponse value,
) extends BillingMeterDetailsResponseMeterDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'billingType': 'Purchase', ...value.toMap()};
}
