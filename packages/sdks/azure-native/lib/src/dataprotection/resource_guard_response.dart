// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_guard_operation_response.dart';

class const ResourceGuardResponse({
  /// This flag indicates whether auto approval is allowed or not.
  required final pulumi.Input<bool> allowAutoApprovals,

  /// Description about the pre-req steps to perform all the critical operations.
  required final pulumi.Input<String> description,

  /// Provisioning state of the BackupVault resource
  required final pulumi.Input<String> provisioningState,

  /// {readonly} List of operation details those are protected by the ResourceGuard resource
  required final pulumi.Input<List<ResourceGuardOperationResponse>>
  resourceGuardOperations,

  /// List of critical operations which are not protected by this resourceGuard
  final pulumi.Input<List<String>?>? vaultCriticalOperationExclusionList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAutoApprovals': allowAutoApprovals,
      'description': description,
      'provisioningState': provisioningState,
      'resourceGuardOperations':
          pulumi.Input.mapInputValue<
            List<ResourceGuardOperationResponse>,
            List<Map<String, dynamic>>
          >(
            resourceGuardOperations,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceGuardOperationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vaultCriticalOperationExclusionList':
          ?vaultCriticalOperationExclusionList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAutoApprovals: pulumi.decodeInput(
        map['allowAutoApprovals'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuardOperations: pulumi.decodeInput(
        map['resourceGuardOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceGuardOperationResponse.fromMap,
        ),
      ),
      vaultCriticalOperationExclusionList: pulumi.decodeOptionalInput(
        map['vaultCriticalOperationExclusionList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
