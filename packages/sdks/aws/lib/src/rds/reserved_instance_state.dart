// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reserved_instance_recurring_charge.dart';

/// Input properties used for looking up and filtering ReservedInstance resources.
class const ReservedInstanceState({
  /// ARN for the reserved DB instance.
  final pulumi.Input<String?>? arn,

  /// Currency code for the reserved DB instance.
  final pulumi.Input<String?>? currencyCode,

  /// DB instance class for the reserved DB instance.
  final pulumi.Input<String?>? dbInstanceClass,

  /// Duration of the reservation in seconds.
  final pulumi.Input<int?>? duration,

  /// Fixed price charged for this reserved DB instance.
  final pulumi.Input<double?>? fixedPrice,

  /// Number of instances to reserve. Default value is `1`.
  final pulumi.Input<int?>? instanceCount,

  /// Unique identifier for the lease associated with the reserved DB instance. Amazon Web Services Support might request the lease ID for an issue related to a reserved DB instance.
  final pulumi.Input<String?>? leaseId,

  /// Whether the reservation applies to Multi-AZ deployments.
  final pulumi.Input<bool?>? multiAz,

  /// ID of the Reserved DB instance offering to purchase. To determine an `offeringId`, see the `aws.rds.getReservedInstanceOffering` data source.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? offeringId,

  /// Offering type of this reserved DB instance.
  final pulumi.Input<String?>? offeringType,

  /// Description of the reserved DB instance.
  final pulumi.Input<String?>? productDescription,

  /// Recurring price charged to run this reserved DB instance. See `recurringCharges` below.
  final pulumi.Input<List<ReservedInstanceRecurringCharge>?>? recurringCharges,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Customer-specified identifier to track this reservation.
  final pulumi.Input<String?>? reservationId,

  /// Time the reservation started.
  final pulumi.Input<String?>? startTime,

  /// State of the reserved DB instance.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the DB reservation. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Hourly price charged for this reserved DB instance.
  final pulumi.Input<double?>? usagePrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'currencyCode': ?currencyCode,
      'dbInstanceClass': ?dbInstanceClass,
      'duration': ?duration,
      'fixedPrice': ?fixedPrice,
      'instanceCount': ?instanceCount,
      'leaseId': ?leaseId,
      'multiAz': ?multiAz,
      'offeringId': ?offeringId,
      'offeringType': ?offeringType,
      'productDescription': ?productDescription,
      'recurringCharges':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservedInstanceRecurringCharge>,
            List<Map<String, dynamic>>
          >(
            recurringCharges,
            (value) =>
                pulumi.Input.encodeList<
                  ReservedInstanceRecurringCharge,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'reservationId': ?reservationId,
      'startTime': ?startTime,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'usagePrice': ?usagePrice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      currencyCode: pulumi.decodeOptionalInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      dbInstanceClass: pulumi.decodeOptionalInput(
        map['dbInstanceClass'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(map['duration'], pulumi.decodeInt),
      fixedPrice: pulumi.decodeOptionalInput(
        map['fixedPrice'],
        pulumi.decodeNumber,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      leaseId: pulumi.decodeOptionalInput(map['leaseId'], pulumi.decodeString),
      multiAz: pulumi.decodeOptionalInput(map['multiAz'], pulumi.decodeBool),
      offeringId: pulumi.decodeOptionalInput(
        map['offeringId'],
        pulumi.decodeString,
      ),
      offeringType: pulumi.decodeOptionalInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      productDescription: pulumi.decodeOptionalInput(
        map['productDescription'],
        pulumi.decodeString,
      ),
      recurringCharges: pulumi.decodeOptionalInput(
        map['recurringCharges'],
        (value) => pulumi.decodeObjectList(
          value,
          ReservedInstanceRecurringCharge.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservationId: pulumi.decodeOptionalInput(
        map['reservationId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      usagePrice: pulumi.decodeOptionalInput(
        map['usagePrice'],
        pulumi.decodeNumber,
      ),
    );
  }
}
