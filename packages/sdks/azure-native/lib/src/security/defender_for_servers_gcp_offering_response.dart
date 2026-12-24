// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_servers_gcp_offering_arc_auto_provisioning_response.dart';
import 'defender_for_servers_gcp_offering_defender_for_servers_response.dart';
import 'defender_for_servers_gcp_offering_mde_auto_provisioning_response.dart';
import 'defender_for_servers_gcp_offering_sub_plan_response.dart';
import 'defender_for_servers_gcp_offering_va_auto_provisioning_response.dart';
import 'defender_for_servers_gcp_offering_vm_scanners_response.dart';

/// The Defender for Servers GCP offering configurations
class const DefenderForServersGcpOfferingResponse({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<DefenderForServersGcpOfferingArcAutoProvisioningResponse?>?
  arcAutoProvisioning,

  /// The Defender for servers connection configuration
  final pulumi.Input<DefenderForServersGcpOfferingDefenderForServersResponse?>?
  defenderForServers,

  /// The offering description.
  required final pulumi.Input<String> description,

  /// The Microsoft Defender for Endpoint autoprovisioning configuration
  final pulumi.Input<DefenderForServersGcpOfferingMdeAutoProvisioningResponse?>?
  mdeAutoProvisioning,

  /// The type of the security offering.
  /// Expected value is 'DefenderForServersGcp'.
  required final pulumi.Input<String> offeringType,

  /// configuration for the servers offering subPlan
  final pulumi.Input<DefenderForServersGcpOfferingSubPlanResponse?>? subPlan,

  /// The Vulnerability Assessment autoprovisioning configuration
  final pulumi.Input<DefenderForServersGcpOfferingVaAutoProvisioningResponse?>?
  vaAutoProvisioning,

  /// The Microsoft Defender for Server VM scanning configuration
  final pulumi.Input<DefenderForServersGcpOfferingVmScannersResponse?>?
  vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingArcAutoProvisioningResponse,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'defenderForServers':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingDefenderForServersResponse,
            Map<String, dynamic>
          >(defenderForServers, (value) => value.toMap()),
      'description': description,
      'mdeAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingMdeAutoProvisioningResponse,
            Map<String, dynamic>
          >(mdeAutoProvisioning, (value) => value.toMap()),
      'offeringType': offeringType,
      'subPlan':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingSubPlanResponse,
            Map<String, dynamic>
          >(subPlan, (value) => value.toMap()),
      'vaAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingVaAutoProvisioningResponse,
            Map<String, dynamic>
          >(vaAutoProvisioning, (value) => value.toMap()),
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingVmScannersResponse,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderForServersGcpOfferingArcAutoProvisioningResponse.fromMap,
      ),
      defenderForServers: pulumi.decodeOptionalObjectInput(
        map['defenderForServers'],
        DefenderForServersGcpOfferingDefenderForServersResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      mdeAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['mdeAutoProvisioning'],
        DefenderForServersGcpOfferingMdeAutoProvisioningResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      subPlan: pulumi.decodeOptionalObjectInput(
        map['subPlan'],
        DefenderForServersGcpOfferingSubPlanResponse.fromMap,
      ),
      vaAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['vaAutoProvisioning'],
        DefenderForServersGcpOfferingVaAutoProvisioningResponse.fromMap,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderForServersGcpOfferingVmScannersResponse.fromMap,
      ),
    );
  }
}
