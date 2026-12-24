// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupRoleManagementPolicyActiveAssignmentRules({
  /// Must an assignment have an expiry date. `false` allows permanent assignment.
  final pulumi.Input<bool?>? expirationRequired,

  /// The maximum length of time an assignment can be valid, as an ISO8601 duration. Permitted values: `P15D`, `P30D`, `P90D`, `P180D`, or `P365D`.
  final pulumi.Input<String?>? expireAfter,

  /// Is a justification required to create new assignments.
  final pulumi.Input<bool?>? requireJustification,

  /// Is multi-factor authentication required to create new assignments.
  final pulumi.Input<bool?>? requireMultifactorAuthentication,

  /// Is ticket information required to create new assignments.
  ///
  /// One of `expirationRequired` or `expireAfter` must be provided.
  final pulumi.Input<bool?>? requireTicketInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationRequired': ?expirationRequired,
      'expireAfter': ?expireAfter,
      'requireJustification': ?requireJustification,
      'requireMultifactorAuthentication': ?requireMultifactorAuthentication,
      'requireTicketInfo': ?requireTicketInfo,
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
      requireJustification: pulumi.decodeOptionalInput(
        map['requireJustification'],
        pulumi.decodeBool,
      ),
      requireMultifactorAuthentication: pulumi.decodeOptionalInput(
        map['requireMultifactorAuthentication'],
        pulumi.decodeBool,
      ),
      requireTicketInfo: pulumi.decodeOptionalInput(
        map['requireTicketInfo'],
        pulumi.decodeBool,
      ),
    );
  }
}
