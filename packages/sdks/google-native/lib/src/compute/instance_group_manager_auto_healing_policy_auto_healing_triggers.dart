// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_auto_healing_policy_auto_healing_triggers_on_health_check.dart';

class const InstanceGroupManagerAutoHealingPolicyAutoHealingTriggers({
  /// If you have configured an application-based health check for the group, this field controls whether to trigger VM autohealing based on a failed health check. Valid values are: - ON (default): The group recreates running VMs that fail the application-based health check. - OFF: When set to OFF, you can still observe instance health state, but the group does not recreate VMs that fail the application-based health check. This is useful for troubleshooting and setting up your health check configuration.
  final pulumi.Input<
    InstanceGroupManagerAutoHealingPolicyAutoHealingTriggersOnHealthCheck?
  >?
  onHealthCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerAutoHealingPolicyAutoHealingTriggersOnHealthCheck,
            String
          >(onHealthCheck, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onHealthCheck: pulumi.decodeEnumOptionalInput(
        map['onHealthCheck'],
        InstanceGroupManagerAutoHealingPolicyAutoHealingTriggersOnHealthCheck
            .fromValue,
      ),
    );
  }
}
