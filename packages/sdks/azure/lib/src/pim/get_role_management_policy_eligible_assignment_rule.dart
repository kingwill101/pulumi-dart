// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoleManagementPolicyEligibleAssignmentRule({
  /// (Boolean) Must an assignment have an expiry date.
  required final pulumi.Input<bool> expirationRequired,

  /// (String) The maximum length of time an assignment can be valid, as an ISO8601 duration.
  required final pulumi.Input<String> expireAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationRequired': expirationRequired,
      'expireAfter': expireAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationRequired: pulumi.decodeInput(
        map['expirationRequired'],
        pulumi.decodeBool,
      ),
      expireAfter: pulumi.decodeInput(map['expireAfter'], pulumi.decodeString),
    );
  }
}
