// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_fo_databases_aws_offering_arc_auto_provisioning_response.dart';
import 'defender_fo_databases_aws_offering_databases_dspm_response.dart';
import 'defender_fo_databases_aws_offering_rds_response.dart';

/// The Defender for Databases AWS offering
class const DefenderFoDatabasesAwsOfferingResponse({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<
    DefenderFoDatabasesAwsOfferingArcAutoProvisioningResponse?
  >?
  arcAutoProvisioning,

  /// The databases data security posture management (DSPM) configuration
  final pulumi.Input<DefenderFoDatabasesAwsOfferingDatabasesDspmResponse?>?
  databasesDspm,

  /// The offering description.
  required final pulumi.Input<String> description,

  /// The type of the security offering.
  /// Expected value is 'DefenderForDatabasesAws'.
  required final pulumi.Input<String> offeringType,

  /// The RDS configuration
  final pulumi.Input<DefenderFoDatabasesAwsOfferingRdsResponse?>? rds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderFoDatabasesAwsOfferingArcAutoProvisioningResponse,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'databasesDspm':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderFoDatabasesAwsOfferingDatabasesDspmResponse,
            Map<String, dynamic>
          >(databasesDspm, (value) => value.toMap()),
      'description': description,
      'offeringType': offeringType,
      'rds':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderFoDatabasesAwsOfferingRdsResponse,
            Map<String, dynamic>
          >(rds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderFoDatabasesAwsOfferingArcAutoProvisioningResponse.fromMap,
      ),
      databasesDspm: pulumi.decodeOptionalObjectInput(
        map['databasesDspm'],
        DefenderFoDatabasesAwsOfferingDatabasesDspmResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      rds: pulumi.decodeOptionalObjectInput(
        map['rds'],
        DefenderFoDatabasesAwsOfferingRdsResponse.fromMap,
      ),
    );
  }
}
