// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_response_container_v1beta1.dart';

/// MaintenancePolicy defines the maintenance policy to be used for the cluster.
class const MaintenancePolicyResponseContainerV1beta1({
  /// A hash identifying the version of this policy, so that updates to fields of the policy won't accidentally undo intermediate changes (and so that users of the API unaware of some fields won't accidentally remove other fields). Make a `get()` request to the cluster to get the current resource version and include it with requests to set the policy.
  required final pulumi.Input<String> resourceVersion,

  /// Specifies the maintenance window in which maintenance may be performed.
  required final pulumi.Input<MaintenanceWindowResponseContainerV1beta1> window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceVersion': resourceVersion,
      'window':
          pulumi.Input.mapInputValue<
            MaintenanceWindowResponseContainerV1beta1,
            Map<String, dynamic>
          >(window, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceVersion: pulumi.decodeInput(
        map['resourceVersion'],
        pulumi.decodeString,
      ),
      window: pulumi.decodeObjectInput(
        map['window'],
        MaintenanceWindowResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
