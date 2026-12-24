// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_instance_failover_group_read_write_endpoint_failover_policy.dart';

/// {@template pulumi_mssql_managed_instance_failover_group_managed_instance_failover_group_args_doc}
/// The set of arguments for ManagedInstanceFailoverGroup.
/// {@endtemplate}
/// {@macro pulumi_mssql_managed_instance_failover_group_managed_instance_failover_group_args_doc}
class const ManagedInstanceFailoverGroupArgs({
  /// The Azure Region where the Managed Instance Failover Group should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the Azure SQL Managed Instance which will be replicated using a Managed Instance Failover Group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managedInstanceId,

  /// The name which should be used for this Managed Instance Failover Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Azure SQL Managed Instance which will be replicated to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> partnerManagedInstanceId,

  /// A `readWriteEndpointFailoverPolicy` block as defined below.
  required final pulumi.Input<
    ManagedInstanceFailoverGroupReadWriteEndpointFailoverPolicy
  >
  readWriteEndpointFailoverPolicy,

  /// Failover policy for the read-only endpoint. Defaults to `true`.
  final pulumi.Input<bool?>? readonlyEndpointFailoverPolicyEnabled,

  /// The type of the secondary Managed Instance. Possible values are `Geo`, `Standby`. Defaults to `Geo`.
  final pulumi.Input<String?>? secondaryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managedInstanceId': managedInstanceId,
      'name': ?name,
      'partnerManagedInstanceId': partnerManagedInstanceId,
      'readWriteEndpointFailoverPolicy':
          pulumi.Input.mapInputValue<
            ManagedInstanceFailoverGroupReadWriteEndpointFailoverPolicy,
            Map<String, dynamic>
          >(readWriteEndpointFailoverPolicy, (value) => value.toMap()),
      'readonlyEndpointFailoverPolicyEnabled':
          ?readonlyEndpointFailoverPolicyEnabled,
      'secondaryType': ?secondaryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedInstanceId: pulumi.decodeInput(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partnerManagedInstanceId: pulumi.decodeInput(
        map['partnerManagedInstanceId'],
        pulumi.decodeString,
      ),
      readWriteEndpointFailoverPolicy: pulumi.decodeObjectInput(
        map['readWriteEndpointFailoverPolicy'],
        ManagedInstanceFailoverGroupReadWriteEndpointFailoverPolicy.fromMap,
      ),
      readonlyEndpointFailoverPolicyEnabled: pulumi.decodeOptionalInput(
        map['readonlyEndpointFailoverPolicyEnabled'],
        pulumi.decodeBool,
      ),
      secondaryType: pulumi.decodeOptionalInput(
        map['secondaryType'],
        pulumi.decodeString,
      ),
    );
  }
}
