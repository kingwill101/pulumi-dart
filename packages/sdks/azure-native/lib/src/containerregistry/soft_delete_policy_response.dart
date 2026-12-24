// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The soft delete policy for a container registry
class SoftDeletePolicyResponse {
  /// The timestamp when the policy was last updated.
  final pulumi.Input<String> lastUpdatedTime;

  /// The number of days after which a soft-deleted item is permanently deleted.
  final pulumi.Input<int?>? retentionDays;

  /// The value that indicates whether the policy is enabled or not.
  final pulumi.Input<String?>? status;

  /// Creates a new [SoftDeletePolicyResponse].
  /// [lastUpdatedTime] The timestamp when the policy was last updated.
  /// [retentionDays] The number of days after which a soft-deleted item is permanently deleted.
  /// [status] The value that indicates whether the policy is enabled or not.
  new({
    required this.lastUpdatedTime,
    pulumi.Input<int?>? retentionDays,
    pulumi.Input<String?>? status,
  }) : retentionDays = retentionDays ?? pulumi.Input.fromValue(7),
       status = status ?? pulumi.Input.fromValue('disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedTime': lastUpdatedTime,
      'retentionDays': ?retentionDays,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedTime: pulumi.decodeInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
