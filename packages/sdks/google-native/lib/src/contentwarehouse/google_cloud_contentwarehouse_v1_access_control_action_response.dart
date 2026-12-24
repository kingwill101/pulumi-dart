// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_iam_v1_policy_response.dart';

/// Represents the action responsible for access control list management operations.
class const GoogleCloudContentwarehouseV1AccessControlActionResponse({
  /// Identifies the type of operation.
  required final pulumi.Input<String> operationType,

  /// Represents the new policy from which bindings are added, removed or replaced based on the type of the operation. the policy is limited to a few 10s of KB.
  required final pulumi.Input<GoogleIamV1PolicyResponse> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationType': operationType,
      'policy':
          pulumi.Input.mapInputValue<
            GoogleIamV1PolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationType: pulumi.decodeInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeObjectInput(
        map['policy'],
        GoogleIamV1PolicyResponse.fromMap,
      ),
    );
  }
}
