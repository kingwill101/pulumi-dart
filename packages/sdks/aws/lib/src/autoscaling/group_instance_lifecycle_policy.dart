// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_instance_lifecycle_policy_retention_triggers.dart';

class const GroupInstanceLifecyclePolicy({
  /// Conditions that trigger instance retention behavior. Defined below.
  final pulumi.Input<GroupInstanceLifecyclePolicyRetentionTriggers?>?
  retentionTriggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionTriggers':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInstanceLifecyclePolicyRetentionTriggers,
            Map<String, dynamic>
          >(retentionTriggers, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionTriggers: pulumi.decodeOptionalObjectInput(
        map['retentionTriggers'],
        GroupInstanceLifecyclePolicyRetentionTriggers.fromMap,
      ),
    );
  }
}
