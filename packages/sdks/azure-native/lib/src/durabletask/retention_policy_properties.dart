// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_policy_details.dart';

/// The retention policy settings for the resource
class const RetentionPolicyProperties({
  /// The orchestration retention policies
  final pulumi.Input<List<RetentionPolicyDetails>?>? retentionPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RetentionPolicyDetails>,
            List<Map<String, dynamic>>
          >(
            retentionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RetentionPolicyDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPolicies: pulumi.decodeOptionalInput(
        map['retentionPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RetentionPolicyDetails.fromMap),
      ),
    );
  }
}
