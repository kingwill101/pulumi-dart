// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_fo_databases_aws_offering_arc_auto_provisioning.dart';
import 'defender_fo_databases_aws_offering_databases_dspm.dart';
import 'defender_fo_databases_aws_offering_rds.dart';

/// The Defender for Databases AWS offering
class const DefenderFoDatabasesAwsOffering({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<DefenderFoDatabasesAwsOfferingArcAutoProvisioning?>?
  arcAutoProvisioning,

  /// The databases data security posture management (DSPM) configuration
  final pulumi.Input<DefenderFoDatabasesAwsOfferingDatabasesDspm?>?
  databasesDspm,

  /// The type of the security offering.
  /// Expected value is 'DefenderForDatabasesAws'.
  required final pulumi.Input<String> offeringType,

  /// The RDS configuration
  final pulumi.Input<DefenderFoDatabasesAwsOfferingRds?>? rds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderFoDatabasesAwsOfferingArcAutoProvisioning,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'databasesDspm':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderFoDatabasesAwsOfferingDatabasesDspm,
            Map<String, dynamic>
          >(databasesDspm, (value) => value.toMap()),
      'offeringType': offeringType,
      'rds':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderFoDatabasesAwsOfferingRds,
            Map<String, dynamic>
          >(rds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderFoDatabasesAwsOfferingArcAutoProvisioning.fromMap,
      ),
      databasesDspm: pulumi.decodeOptionalObjectInput(
        map['databasesDspm'],
        DefenderFoDatabasesAwsOfferingDatabasesDspm.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      rds: pulumi.decodeOptionalObjectInput(
        map['rds'],
        DefenderFoDatabasesAwsOfferingRds.fromMap,
      ),
    );
  }
}
