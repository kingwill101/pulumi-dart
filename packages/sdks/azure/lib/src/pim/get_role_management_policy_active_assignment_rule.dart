// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoleManagementPolicyActiveAssignmentRule({
  /// (Boolean) Must an assignment have an expiry date.
  required final pulumi.Input<bool> expirationRequired,

  /// (String) The maximum length of time an assignment can be valid, as an ISO8601 duration.
  required final pulumi.Input<String> expireAfter,

  /// (Boolean) Is a justification required to create new assignments.
  required final pulumi.Input<bool> requireJustification,

  /// (Boolean) Is multi-factor authentication required to create new assignments.
  required final pulumi.Input<bool> requireMultifactorAuthentication,

  /// (Boolean) Is ticket information required to create new assignments.
  required final pulumi.Input<bool> requireTicketInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationRequired': expirationRequired,
      'expireAfter': expireAfter,
      'requireJustification': requireJustification,
      'requireMultifactorAuthentication': requireMultifactorAuthentication,
      'requireTicketInfo': requireTicketInfo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationRequired: pulumi.decodeInput(
        map['expirationRequired'],
        pulumi.decodeBool,
      ),
      expireAfter: pulumi.decodeInput(map['expireAfter'], pulumi.decodeString),
      requireJustification: pulumi.decodeInput(
        map['requireJustification'],
        pulumi.decodeBool,
      ),
      requireMultifactorAuthentication: pulumi.decodeInput(
        map['requireMultifactorAuthentication'],
        pulumi.decodeBool,
      ),
      requireTicketInfo: pulumi.decodeInput(
        map['requireTicketInfo'],
        pulumi.decodeBool,
      ),
    );
  }
}
