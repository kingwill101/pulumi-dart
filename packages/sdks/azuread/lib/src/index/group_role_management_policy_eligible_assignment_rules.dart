// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupRoleManagementPolicyEligibleAssignmentRules({
  /// Must an assignment have an expiry date. `false` allows permanent assignment.
  final pulumi.Input<bool?>? expirationRequired,

  /// The maximum length of time an assignment can be valid, as an ISO8601 duration. Permitted values: `P15D`, `P30D`, `P90D`, `P180D`, or `P365D`.
  ///
  /// One of `expirationRequired` or `expireAfter` must be provided.
  final pulumi.Input<String?>? expireAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationRequired': ?expirationRequired,
      'expireAfter': ?expireAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationRequired: pulumi.decodeOptionalInput(
        map['expirationRequired'],
        pulumi.decodeBool,
      ),
      expireAfter: pulumi.decodeOptionalInput(
        map['expireAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
