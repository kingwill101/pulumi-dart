// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_servers_aws_offering_arc_auto_provisioning_response.dart';
import 'defender_for_servers_aws_offering_defender_for_servers_response.dart';
import 'defender_for_servers_aws_offering_mde_auto_provisioning_response.dart';
import 'defender_for_servers_aws_offering_sub_plan_response.dart';
import 'defender_for_servers_aws_offering_va_auto_provisioning_response.dart';
import 'defender_for_servers_aws_offering_vm_scanners_response.dart';

/// The Defender for Servers AWS offering
class const DefenderForServersAwsOfferingResponse({
  /// The ARC autoprovisioning configuration
  final pulumi.Input<DefenderForServersAwsOfferingArcAutoProvisioningResponse?>?
  arcAutoProvisioning,

  /// The Defender for servers connection configuration
  final pulumi.Input<DefenderForServersAwsOfferingDefenderForServersResponse?>?
  defenderForServers,

  /// The offering description.
  required final pulumi.Input<String> description,

  /// The Microsoft Defender for Endpoint autoprovisioning configuration
  final pulumi.Input<DefenderForServersAwsOfferingMdeAutoProvisioningResponse?>?
  mdeAutoProvisioning,

  /// The type of the security offering.
  /// Expected value is 'DefenderForServersAws'.
  required final pulumi.Input<String> offeringType,

  /// configuration for the servers offering subPlan
  final pulumi.Input<DefenderForServersAwsOfferingSubPlanResponse?>? subPlan,

  /// The Vulnerability Assessment autoprovisioning configuration
  final pulumi.Input<DefenderForServersAwsOfferingVaAutoProvisioningResponse?>?
  vaAutoProvisioning,

  /// The Microsoft Defender for Server VM scanning configuration
  final pulumi.Input<DefenderForServersAwsOfferingVmScannersResponse?>?
  vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingArcAutoProvisioningResponse,
            Map<String, dynamic>
          >(arcAutoProvisioning, (value) => value.toMap()),
      'defenderForServers':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingDefenderForServersResponse,
            Map<String, dynamic>
          >(defenderForServers, (value) => value.toMap()),
      'description': description,
      'mdeAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingMdeAutoProvisioningResponse,
            Map<String, dynamic>
          >(mdeAutoProvisioning, (value) => value.toMap()),
      'offeringType': offeringType,
      'subPlan':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingSubPlanResponse,
            Map<String, dynamic>
          >(subPlan, (value) => value.toMap()),
      'vaAutoProvisioning':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingVaAutoProvisioningResponse,
            Map<String, dynamic>
          >(vaAutoProvisioning, (value) => value.toMap()),
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForServersAwsOfferingVmScannersResponse,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['arcAutoProvisioning'],
        DefenderForServersAwsOfferingArcAutoProvisioningResponse.fromMap,
      ),
      defenderForServers: pulumi.decodeOptionalObjectInput(
        map['defenderForServers'],
        DefenderForServersAwsOfferingDefenderForServersResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      mdeAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['mdeAutoProvisioning'],
        DefenderForServersAwsOfferingMdeAutoProvisioningResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      subPlan: pulumi.decodeOptionalObjectInput(
        map['subPlan'],
        DefenderForServersAwsOfferingSubPlanResponse.fromMap,
      ),
      vaAutoProvisioning: pulumi.decodeOptionalObjectInput(
        map['vaAutoProvisioning'],
        DefenderForServersAwsOfferingVaAutoProvisioningResponse.fromMap,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderForServersAwsOfferingVmScannersResponse.fromMap,
      ),
    );
  }
}
