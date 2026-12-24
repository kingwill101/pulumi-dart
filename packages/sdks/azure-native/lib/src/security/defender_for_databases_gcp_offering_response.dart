// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_databases_gcp_offering_arc_auto_provisioning_response.dart';
import 'defender_for_databases_gcp_offering_defender_for_databases_arc_auto_provisioning_response.dart';

/// The Defender for Databases GCP offering configurations
class const DefenderForDatabasesGcpOfferingResponse({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<
    DefenderForDatabasesGcpOfferingArcAutoProvisioningResponse?
  >?
  arcAutoProvisioning,

  /// The native cloud connection configuration
  final pulumi.Input<
    DefenderForDatabasesGcpOfferingDefenderForDatabasesArcAutoProvisioningResponse?
  >?
  defenderForDatabasesArcAutoProvisioning,

  /// The offering description.
  required final pulumi.Input<String> description,

  /// The type of the security offering.
  /// Expected value is 'DefenderForDatabasesGcp'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForDatabasesGcpOfferingArcAutoProvisioningResponse,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'defenderForDatabasesArcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForDatabasesGcpOfferingDefenderForDatabasesArcAutoProvisioningResponse,
            Map<String, dynamic>
          >(defenderForDatabasesArcAutoProvisioning, (value) => value.toMap()),
      'description': description,
      'offeringType': offeringType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderForDatabasesGcpOfferingArcAutoProvisioningResponse.fromMap,
      ),
      defenderForDatabasesArcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['defenderForDatabasesArcAutoProvisioning'],
        DefenderForDatabasesGcpOfferingDefenderForDatabasesArcAutoProvisioningResponse
            .fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
