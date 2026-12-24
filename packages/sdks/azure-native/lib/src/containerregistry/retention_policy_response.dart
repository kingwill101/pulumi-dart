// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The retention policy for a container registry.
class RetentionPolicyResponse {
  /// The number of days to retain an untagged manifest after which it gets purged.
  final pulumi.Input<int?>? days;

  /// The timestamp when the policy was last updated.
  final pulumi.Input<String> lastUpdatedTime;

  /// The value that indicates whether the policy is enabled or not.
  final pulumi.Input<String?>? status;

  /// Creates a new [RetentionPolicyResponse].
  /// [days] The number of days to retain an untagged manifest after which it gets purged.
  /// [lastUpdatedTime] The timestamp when the policy was last updated.
  /// [status] The value that indicates whether the policy is enabled or not.
  new({
    pulumi.Input<int?>? days,
    required this.lastUpdatedTime,
    pulumi.Input<String?>? status,
  }) : days = days ?? pulumi.Input.fromValue(7),
       status = status ?? pulumi.Input.fromValue('disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'lastUpdatedTime': lastUpdatedTime,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      lastUpdatedTime: pulumi.decodeInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
