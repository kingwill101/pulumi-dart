// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_admin_cluster_platform_config_bundle_status_condition.dart';

class const VmwareAdminClusterPlatformConfigBundleStatus({
  /// (Output)
  /// ResourceConditions provide a standard mechanism for higher-level status reporting from admin cluster controller.
  /// Structure is documented below.
  final pulumi.Input<
    List<VmwareAdminClusterPlatformConfigBundleStatusCondition>?
  >?
  conditions,

  /// (Output)
  /// Human-friendly representation of the error message from the admin cluster
  /// controller. The error message can be temporary as the admin cluster
  /// controller creates a cluster or node pool. If the error message persists
  /// for a longer period of time, it can be used to surface error message to
  /// indicate real problems requiring user intervention.
  final pulumi.Input<String?>? errorMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmwareAdminClusterPlatformConfigBundleStatusCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareAdminClusterPlatformConfigBundleStatusCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errorMessage': ?errorMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          VmwareAdminClusterPlatformConfigBundleStatusCondition.fromMap,
        ),
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
