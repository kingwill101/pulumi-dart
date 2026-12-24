// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distributed_availability_group_database.dart';

/// {@template pulumi_sql_distributed_availability_group_args_doc}
/// The set of arguments for DistributedAvailabilityGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_distributed_availability_group_args_doc}
class const DistributedAvailabilityGroupArgs({
  /// Databases in the distributed availability group
  final pulumi.Input<List<DistributedAvailabilityGroupDatabase>?>? databases,

  /// The distributed availability group name.
  final pulumi.Input<String?>? distributedAvailabilityGroupName,

  /// The link failover mode - can be Manual if intended to be used for two-way failover with a supported SQL Server, or None for one-way failover to Azure.
  final pulumi.Input<dynamic>? failoverMode,

  /// Managed instance side availability group name
  final pulumi.Input<String?>? instanceAvailabilityGroupName,

  /// Managed instance side link role
  final pulumi.Input<dynamic>? instanceLinkRole,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// SQL server side availability group name
  final pulumi.Input<String?>? partnerAvailabilityGroupName,

  /// SQL server side endpoint - IP or DNS resolvable name
  final pulumi.Input<String?>? partnerEndpoint,

  /// Replication mode of the link
  final pulumi.Input<dynamic>? replicationMode,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Database seeding mode – can be Automatic (default), or Manual for supported scenarios.
  final pulumi.Input<dynamic>? seedingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributedAvailabilityGroupDatabase>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  DistributedAvailabilityGroupDatabase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'distributedAvailabilityGroupName': ?distributedAvailabilityGroupName,
      'failoverMode': ?failoverMode,
      'instanceAvailabilityGroupName': ?instanceAvailabilityGroupName,
      'instanceLinkRole': ?instanceLinkRole,
      'managedInstanceName': managedInstanceName,
      'partnerAvailabilityGroupName': ?partnerAvailabilityGroupName,
      'partnerEndpoint': ?partnerEndpoint,
      'replicationMode': ?replicationMode,
      'resourceGroupName': resourceGroupName,
      'seedingMode': ?seedingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributedAvailabilityGroupDatabase.fromMap,
        ),
      ),
      distributedAvailabilityGroupName: pulumi.decodeOptionalInput(
        map['distributedAvailabilityGroupName'],
        pulumi.decodeString,
      ),
      failoverMode: pulumi.decodeOptionalInput(
        map['failoverMode'],
        (value) => value,
      ),
      instanceAvailabilityGroupName: pulumi.decodeOptionalInput(
        map['instanceAvailabilityGroupName'],
        pulumi.decodeString,
      ),
      instanceLinkRole: pulumi.decodeOptionalInput(
        map['instanceLinkRole'],
        (value) => value,
      ),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      partnerAvailabilityGroupName: pulumi.decodeOptionalInput(
        map['partnerAvailabilityGroupName'],
        pulumi.decodeString,
      ),
      partnerEndpoint: pulumi.decodeOptionalInput(
        map['partnerEndpoint'],
        pulumi.decodeString,
      ),
      replicationMode: pulumi.decodeOptionalInput(
        map['replicationMode'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      seedingMode: pulumi.decodeOptionalInput(
        map['seedingMode'],
        (value) => value,
      ),
    );
  }
}
