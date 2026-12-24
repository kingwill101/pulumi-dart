// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_servers_aws_offering_arc_auto_provisioning.dart';
import 'defender_for_servers_aws_offering_defender_for_servers.dart';
import 'defender_for_servers_aws_offering_mde_auto_provisioning.dart';
import 'defender_for_servers_aws_offering_sub_plan.dart';
import 'defender_for_servers_aws_offering_va_auto_provisioning.dart';
import 'defender_for_servers_aws_offering_vm_scanners.dart';

/// The Defender for Servers AWS offering
class const DefenderForServersAwsOffering({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<DefenderForServersAwsOfferingArcAutoProvisioning?>?
  arcAutoProvisioning,

  /// The Defender for servers connection configuration
  final pulumi.Input<DefenderForServersAwsOfferingDefenderForServers?>?
  defenderForServers,

  /// The Microsoft Defender for Endpoint autoprovisioning configuration
  final pulumi.Input<DefenderForServersAwsOfferingMdeAutoProvisioning?>?
  mdeAutoProvisioning,

  /// The type of the security offering.
  /// Expected value is 'DefenderForServersAws'.
  required final pulumi.Input<String> offeringType,

  /// configuration for the servers offering subPlan
  final pulumi.Input<DefenderForServersAwsOfferingSubPlan?>? subPlan,

  /// The Vulnerability Assessment autoprovisioning configuration
  final pulumi.Input<DefenderForServersAwsOfferingVaAutoProvisioning?>?
  vaAutoProvisioning,

  /// The Microsoft Defender for Server VM scanning configuration
  final pulumi.Input<DefenderForServersAwsOfferingVmScanners?>? vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingArcAutoProvisioning,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'defenderForServers':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingDefenderForServers,
            Map<String, dynamic>
          >(defenderForServers, (value) => value.toMap()),
      'mdeAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingMdeAutoProvisioning,
            Map<String, dynamic>
          >(mdeAutoProvisioning, (value) => value.toMap()),
      'offeringType': offeringType,
      'subPlan':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingSubPlan,
            Map<String, dynamic>
          >(subPlan, (value) => value.toMap()),
      'vaAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingVaAutoProvisioning,
            Map<String, dynamic>
          >(vaAutoProvisioning, (value) => value.toMap()),
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingVmScanners,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderForServersAwsOfferingArcAutoProvisioning.fromMap,
      ),
      defenderForServers: pulumi.decodeOptionalObjectInput(
        map['defenderForServers'],
        DefenderForServersAwsOfferingDefenderForServers.fromMap,
      ),
      mdeAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['mdeAutoProvisioning'],
        DefenderForServersAwsOfferingMdeAutoProvisioning.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      subPlan: pulumi.decodeOptionalObjectInput(
        map['subPlan'],
        DefenderForServersAwsOfferingSubPlan.fromMap,
      ),
      vaAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['vaAutoProvisioning'],
        DefenderForServersAwsOfferingVaAutoProvisioning.fromMap,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderForServersAwsOfferingVmScanners.fromMap,
      ),
    );
  }
}
