// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_duration_response.dart';

/// Simple policy retention.
class const SimpleRetentionPolicyResponse({
  /// Retention duration of the protection policy.
  final pulumi.Input<RetentionDurationResponse?>? retentionDuration,

  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'SimpleRetentionPolicy'.
  required final pulumi.Input<String> retentionPolicyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionDurationResponse,
            Map<String, dynamic>
          >(retentionDuration, (value) => value.toMap()),
      'retentionPolicyType': retentionPolicyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionDuration: pulumi.decodeOptionalObjectInput(
        map['retentionDuration'],
        RetentionDurationResponse.fromMap,
      ),
      retentionPolicyType: pulumi.decodeInput(
        map['retentionPolicyType'],
        pulumi.decodeString,
      ),
    );
  }
}
