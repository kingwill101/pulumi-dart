// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_response.dart';
import 'user_assigned_identity_response.dart';

/// Dictionary of identity properties for the Supercomputer.
class const SupercomputerIdentitiesResponse({
  /// Cluster identity ID.
  required final pulumi.Input<IdentityResponse> clusterIdentity,

  /// Kubelet identity ID used by the supercomputer.
  /// This identity is used by the supercomputer at node level to access Azure resources.
  /// This identity must have ManagedIdentityOperator role on the clusterIdentity.
  required final pulumi.Input<IdentityResponse> kubeletIdentity,

  /// User assigned identity IDs to be used by workloads as federated credentials running on supercomputer. The key value must be the resource ID of the identity resource.
  final pulumi.Input<Map<String, UserAssignedIdentityResponse>?>?
  workloadIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentity':
          pulumi.Input.mapInputValue<IdentityResponse, Map<String, dynamic>>(
            clusterIdentity,
            (value) => value.toMap(),
          ),
      'kubeletIdentity':
          pulumi.Input.mapInputValue<IdentityResponse, Map<String, dynamic>>(
            kubeletIdentity,
            (value) => value.toMap(),
          ),
      'workloadIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedIdentityResponse>,
            Map<String, Map<String, dynamic>>
          >(
            workloadIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedIdentityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentity: pulumi.decodeObjectInput(
        map['clusterIdentity'],
        IdentityResponse.fromMap,
      ),
      kubeletIdentity: pulumi.decodeObjectInput(
        map['kubeletIdentity'],
        IdentityResponse.fromMap,
      ),
      workloadIdentities: pulumi.decodeOptionalInput(
        map['workloadIdentities'],
        (value) =>
            pulumi.decodeObjectMap(value, UserAssignedIdentityResponse.fromMap),
      ),
    );
  }
}
