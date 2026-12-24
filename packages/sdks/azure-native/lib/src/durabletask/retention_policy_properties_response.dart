// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_policy_details_response.dart';

/// The retention policy settings for the resource
class const RetentionPolicyPropertiesResponse({
  /// The status of the last operation
  required final pulumi.Input<String> provisioningState,

  /// The orchestration retention policies
  final pulumi.Input<List<RetentionPolicyDetailsResponse>?>? retentionPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'retentionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RetentionPolicyDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            retentionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RetentionPolicyDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retentionPolicies: pulumi.decodeOptionalInput(
        map['retentionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          RetentionPolicyDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
