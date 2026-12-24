// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_pod_identity_response_provisioning_info.dart';
import 'user_assigned_identity_managed_cluster_response.dart';

/// Details about the pod identity assigned to the Managed Cluster.
class const ManagedClusterPodIdentityResponse({
  /// The binding selector to use for the AzureIdentityBinding resource.
  final pulumi.Input<String?>? bindingSelector,

  /// The user assigned identity details.
  required final pulumi.Input<UserAssignedIdentityManagedClusterResponse>
  identity,

  /// The name of the pod identity.
  required final pulumi.Input<String> name,

  /// The namespace of the pod identity.
  required final pulumi.Input<String> namespace,
  required final pulumi.Input<ManagedClusterPodIdentityResponseProvisioningInfo>
  provisioningInfo,

  /// The current provisioning state of the pod identity.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingSelector': ?bindingSelector,
      'identity':
          pulumi.Input.mapInputValue<
            UserAssignedIdentityManagedClusterResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': name,
      'namespace': namespace,
      'provisioningInfo':
          pulumi.Input.mapInputValue<
            ManagedClusterPodIdentityResponseProvisioningInfo,
            Map<String, dynamic>
          >(provisioningInfo, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingSelector: pulumi.decodeOptionalInput(
        map['bindingSelector'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        UserAssignedIdentityManagedClusterResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      provisioningInfo: pulumi.decodeObjectInput(
        map['provisioningInfo'],
        ManagedClusterPodIdentityResponseProvisioningInfo.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
