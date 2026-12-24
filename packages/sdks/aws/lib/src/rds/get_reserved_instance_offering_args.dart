// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_get_reserved_instance_offering_get_reserved_instance_offering_args_doc}
/// Arguments for getReservedInstanceOffering.
/// {@endtemplate}
/// {@macro pulumi_rds_get_reserved_instance_offering_get_reserved_instance_offering_args_doc}
class const GetReservedInstanceOfferingArgs({
  /// DB instance class for the reserved DB instance.
  required final pulumi.Input<String> dbInstanceClass,

  /// Duration of the reservation in years or seconds. Valid values are `1`, `3`, `31536000`, `94608000`
  required final pulumi.Input<int> duration,

  /// Whether the reservation applies to Multi-AZ deployments.
  required final pulumi.Input<bool> multiAz,

  /// Offering type of this reserved DB instance. Valid values are `No Upfront`, `Partial Upfront`, `All Upfront`.
  required final pulumi.Input<String> offeringType,

  /// Description of the reserved DB instance. Example values are `postgresql`, `aurora-postgresql`, `mysql`, `aurora-mysql`, `mariadb`.
  required final pulumi.Input<String> productDescription,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbInstanceClass': dbInstanceClass,
      'duration': duration,
      'multiAz': multiAz,
      'offeringType': offeringType,
      'productDescription': productDescription,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbInstanceClass: pulumi.decodeInput(
        map['dbInstanceClass'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeInt),
      multiAz: pulumi.decodeInput(map['multiAz'], pulumi.decodeBool),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      productDescription: pulumi.decodeInput(
        map['productDescription'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
