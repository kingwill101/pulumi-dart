// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_cross_instance_replication_config_membership_primary_instance.dart';
import 'instance_cross_instance_replication_config_membership_secondary_instance.dart';

class const InstanceCrossInstanceReplicationConfigMembership({
  /// Details of the primary instance that is used as the replication source for all the secondary instances.
  final pulumi.Input<
    List<InstanceCrossInstanceReplicationConfigMembershipPrimaryInstance>?
  >?
  primaryInstances,

  /// List of secondary instances that are replicating from the primary instance.
  final pulumi.Input<
    List<InstanceCrossInstanceReplicationConfigMembershipSecondaryInstance>?
  >?
  secondaryInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryInstances':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InstanceCrossInstanceReplicationConfigMembershipPrimaryInstance
            >,
            List<Map<String, dynamic>>
          >(
            primaryInstances,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceCrossInstanceReplicationConfigMembershipPrimaryInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryInstances':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InstanceCrossInstanceReplicationConfigMembershipSecondaryInstance
            >,
            List<Map<String, dynamic>>
          >(
            secondaryInstances,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceCrossInstanceReplicationConfigMembershipSecondaryInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryInstances: pulumi.decodeOptionalInput(
        map['primaryInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceCrossInstanceReplicationConfigMembershipPrimaryInstance
              .fromMap,
        ),
      ),
      secondaryInstances: pulumi.decodeOptionalInput(
        map['secondaryInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceCrossInstanceReplicationConfigMembershipSecondaryInstance
              .fromMap,
        ),
      ),
    );
  }
}
