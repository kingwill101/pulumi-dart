// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_pod_identity_provisioning_error_response.dart';

class const ManagedClusterPodIdentityResponseProvisioningInfo({
  /// Pod identity assignment error (if any).
  final pulumi.Input<ManagedClusterPodIdentityProvisioningErrorResponse?>?
  error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterPodIdentityProvisioningErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ManagedClusterPodIdentityProvisioningErrorResponse.fromMap,
      ),
    );
  }
}
