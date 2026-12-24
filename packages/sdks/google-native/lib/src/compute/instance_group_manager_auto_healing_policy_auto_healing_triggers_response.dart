// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerAutoHealingPolicyAutoHealingTriggersResponse({
  /// If you have configured an application-based health check for the group, this field controls whether to trigger VM autohealing based on a failed health check. Valid values are: - ON (default): The group recreates running VMs that fail the application-based health check. - OFF: When set to OFF, you can still observe instance health state, but the group does not recreate VMs that fail the application-based health check. This is useful for troubleshooting and setting up your health check configuration.
  required final pulumi.Input<String> onHealthCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'onHealthCheck': onHealthCheck};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onHealthCheck: pulumi.decodeInput(
        map['onHealthCheck'],
        pulumi.decodeString,
      ),
    );
  }
}
