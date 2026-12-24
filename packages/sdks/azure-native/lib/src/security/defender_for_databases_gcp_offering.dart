// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_databases_gcp_offering_arc_auto_provisioning.dart';
import 'defender_for_databases_gcp_offering_defender_for_databases_arc_auto_provisioning.dart';

/// The Defender for Databases GCP offering configurations
class const DefenderForDatabasesGcpOffering({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<DefenderForDatabasesGcpOfferingArcAutoProvisioning?>?
  arcAutoProvisioning,

  /// The native cloud connection configuration
  final pulumi.Input<
    DefenderForDatabasesGcpOfferingDefenderForDatabasesArcAutoProvisioning?
  >?
  defenderForDatabasesArcAutoProvisioning,

  /// The type of the security offering.
  /// Expected value is 'DefenderForDatabasesGcp'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForDatabasesGcpOfferingArcAutoProvisioning,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'defenderForDatabasesArcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForDatabasesGcpOfferingDefenderForDatabasesArcAutoProvisioning,
            Map<String, dynamic>
          >(defenderForDatabasesArcAutoProvisioning, (value) => value.toMap()),
      'offeringType': offeringType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderForDatabasesGcpOfferingArcAutoProvisioning.fromMap,
      ),
      defenderForDatabasesArcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['defenderForDatabasesArcAutoProvisioning'],
        DefenderForDatabasesGcpOfferingDefenderForDatabasesArcAutoProvisioning
            .fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
