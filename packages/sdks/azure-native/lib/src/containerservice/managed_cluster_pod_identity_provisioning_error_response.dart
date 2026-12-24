// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_pod_identity_provisioning_error_body_response.dart';

/// An error response from the pod identity provisioning.
class const ManagedClusterPodIdentityProvisioningErrorResponse({
  /// Details about the error.
  final pulumi.Input<ManagedClusterPodIdentityProvisioningErrorBodyResponse?>?
  error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterPodIdentityProvisioningErrorBodyResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ManagedClusterPodIdentityProvisioningErrorBodyResponse.fromMap,
      ),
    );
  }
}
