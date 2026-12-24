// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_cross_instance_replication_config_membership_primary_instance.dart';
import 'get_instance_cross_instance_replication_config_membership_secondary_instance.dart';

class const GetInstanceCrossInstanceReplicationConfigMembership({
  /// Details of the primary instance that is used as the replication source for all the secondary instances.
  required final pulumi.Input<
    List<GetInstanceCrossInstanceReplicationConfigMembershipPrimaryInstance>
  >
  primaryInstances,

  /// List of secondary instances that are replicating from the primary instance.
  required final pulumi.Input<
    List<GetInstanceCrossInstanceReplicationConfigMembershipSecondaryInstance>
  >
  secondaryInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryInstances':
          pulumi.Input.mapInputValue<
            List<
              GetInstanceCrossInstanceReplicationConfigMembershipPrimaryInstance
            >,
            List<Map<String, dynamic>>
          >(
            primaryInstances,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceCrossInstanceReplicationConfigMembershipPrimaryInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryInstances':
          pulumi.Input.mapInputValue<
            List<
              GetInstanceCrossInstanceReplicationConfigMembershipSecondaryInstance
            >,
            List<Map<String, dynamic>>
          >(
            secondaryInstances,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceCrossInstanceReplicationConfigMembershipSecondaryInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryInstances: pulumi.decodeInput(
        map['primaryInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceCrossInstanceReplicationConfigMembershipPrimaryInstance
              .fromMap,
        ),
      ),
      secondaryInstances: pulumi.decodeInput(
        map['secondaryInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceCrossInstanceReplicationConfigMembershipSecondaryInstance
              .fromMap,
        ),
      ),
    );
  }
}
