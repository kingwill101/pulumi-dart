// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_servers_gcp_offering_arc_auto_provisioning.dart';
import 'defender_for_servers_gcp_offering_defender_for_servers.dart';
import 'defender_for_servers_gcp_offering_mde_auto_provisioning.dart';
import 'defender_for_servers_gcp_offering_sub_plan.dart';
import 'defender_for_servers_gcp_offering_va_auto_provisioning.dart';
import 'defender_for_servers_gcp_offering_vm_scanners.dart';

/// The Defender for Servers GCP offering configurations
class const DefenderForServersGcpOffering({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<DefenderForServersGcpOfferingArcAutoProvisioning?>?
  arcAutoProvisioning,

  /// The Defender for servers connection configuration
  final pulumi.Input<DefenderForServersGcpOfferingDefenderForServers?>?
  defenderForServers,

  /// The Microsoft Defender for Endpoint autoprovisioning configuration
  final pulumi.Input<DefenderForServersGcpOfferingMdeAutoProvisioning?>?
  mdeAutoProvisioning,

  /// The type of the security offering.
  /// Expected value is 'DefenderForServersGcp'.
  required final pulumi.Input<String> offeringType,

  /// configuration for the servers offering subPlan
  final pulumi.Input<DefenderForServersGcpOfferingSubPlan?>? subPlan,

  /// The Vulnerability Assessment autoprovisioning configuration
  final pulumi.Input<DefenderForServersGcpOfferingVaAutoProvisioning?>?
  vaAutoProvisioning,

  /// The Microsoft Defender for Server VM scanning configuration
  final pulumi.Input<DefenderForServersGcpOfferingVmScanners?>? vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingArcAutoProvisioning,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'defenderForServers':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingDefenderForServers,
            Map<String, dynamic>
          >(defenderForServers, (value) => value.toMap()),
      'mdeAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingMdeAutoProvisioning,
            Map<String, dynamic>
          >(mdeAutoProvisioning, (value) => value.toMap()),
      'offeringType': offeringType,
      'subPlan':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingSubPlan,
            Map<String, dynamic>
          >(subPlan, (value) => value.toMap()),
      'vaAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingVaAutoProvisioning,
            Map<String, dynamic>
          >(vaAutoProvisioning, (value) => value.toMap()),
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersGcpOfferingVmScanners,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderForServersGcpOfferingArcAutoProvisioning.fromMap,
      ),
      defenderForServers: pulumi.decodeOptionalObjectInput(
        map['defenderForServers'],
        DefenderForServersGcpOfferingDefenderForServers.fromMap,
      ),
      mdeAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['mdeAutoProvisioning'],
        DefenderForServersGcpOfferingMdeAutoProvisioning.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      subPlan: pulumi.decodeOptionalObjectInput(
        map['subPlan'],
        DefenderForServersGcpOfferingSubPlan.fromMap,
      ),
      vaAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['vaAutoProvisioning'],
        DefenderForServersGcpOfferingVaAutoProvisioning.fromMap,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderForServersGcpOfferingVmScanners.fromMap,
      ),
    );
  }
}
