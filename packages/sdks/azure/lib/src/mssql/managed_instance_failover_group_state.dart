// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_instance_failover_group_partner_region.dart';
import 'managed_instance_failover_group_read_write_endpoint_failover_policy.dart';

/// Input properties used for looking up and filtering ManagedInstanceFailoverGroup resources.
class const ManagedInstanceFailoverGroupState({
  /// The Azure Region where the Managed Instance Failover Group should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the Azure SQL Managed Instance which will be replicated using a Managed Instance Failover Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedInstanceId,

  /// The name which should be used for this Managed Instance Failover Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Azure SQL Managed Instance which will be replicated to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? partnerManagedInstanceId,

  /// A `partnerRegion` block as defined below.
  final pulumi.Input<List<ManagedInstanceFailoverGroupPartnerRegion>?>?
  partnerRegions,

  /// A `readWriteEndpointFailoverPolicy` block as defined below.
  final pulumi.Input<
    ManagedInstanceFailoverGroupReadWriteEndpointFailoverPolicy?
  >?
  readWriteEndpointFailoverPolicy,

  /// Failover policy for the read-only endpoint. Defaults to `true`.
  final pulumi.Input<bool?>? readonlyEndpointFailoverPolicyEnabled,

  /// The partner replication role of the Managed Instance Failover Group.
  final pulumi.Input<String?>? role,

  /// The type of the secondary Managed Instance. Possible values are `Geo`, `Standby`. Defaults to `Geo`.
  final pulumi.Input<String?>? secondaryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managedInstanceId': ?managedInstanceId,
      'name': ?name,
      'partnerManagedInstanceId': ?partnerManagedInstanceId,
      'partnerRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedInstanceFailoverGroupPartnerRegion>,
            List<Map<String, dynamic>>
          >(
            partnerRegions,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedInstanceFailoverGroupPartnerRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readWriteEndpointFailoverPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedInstanceFailoverGroupReadWriteEndpointFailoverPolicy,
            Map<String, dynamic>
          >(readWriteEndpointFailoverPolicy, (value) => value.toMap()),
      'readonlyEndpointFailoverPolicyEnabled':
          ?readonlyEndpointFailoverPolicyEnabled,
      'role': ?role,
      'secondaryType': ?secondaryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedInstanceId: pulumi.decodeOptionalInput(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partnerManagedInstanceId: pulumi.decodeOptionalInput(
        map['partnerManagedInstanceId'],
        pulumi.decodeString,
      ),
      partnerRegions: pulumi.decodeOptionalInput(
        map['partnerRegions'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedInstanceFailoverGroupPartnerRegion.fromMap,
        ),
      ),
      readWriteEndpointFailoverPolicy: pulumi.decodeOptionalObjectInput(
        map['readWriteEndpointFailoverPolicy'],
        ManagedInstanceFailoverGroupReadWriteEndpointFailoverPolicy.fromMap,
      ),
      readonlyEndpointFailoverPolicyEnabled: pulumi.decodeOptionalInput(
        map['readonlyEndpointFailoverPolicyEnabled'],
        pulumi.decodeBool,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      secondaryType: pulumi.decodeOptionalInput(
        map['secondaryType'],
        pulumi.decodeString,
      ),
    );
  }
}
